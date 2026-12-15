//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

// `[UnscopedEnum]` and the `class` keyword specify contradictory scopes for
// an enum: the attribute makes it unscoped, `class` makes it scoped. The
// combination must be diagnosed instead of silently resolving to unscoped.

[UnscopedEnum]
/*CHECK:
 ^^^^^^^^^^^^ conflicting scoped/unscoped enum specification
 ^^^^^^^^^^^^ '[UnscopedEnum]' attribute makes the enum unscoped, which conflicts with the 'class' keyword; the enum is treated as unscoped
*/
enum class TestEnum
/*CHECK:
     ^^^^^ 'class' makes the enum scoped
*/
{
    Value1,
    Value2,
}

// The non-conflicting combinations stay valid.
[UnscopedEnum]
enum PlainUnscoped
{
    Value3,
}

enum class ScopedEnum
{
    Value4,
}

[numthreads(1, 1, 1)]
void main(uint3 threadId : SV_DispatchThreadId)
{
    // Only the unscoped enums can be accessed without qualification.
    int x = Value1;
    int y = Value3;
    int z = int(ScopedEnum.Value4);
}
