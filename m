From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/types: Improve lazyAttrsOf, attrsWith/lazy docs
Date: Fri, 23 May 2025 10:57:24 +0000
Message-ID: <410113.patch.f3bd14bc4026@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113/commits/f3bd14bc4026cd11c75b32566e6ad7cecc0a0aff
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Elaborate the laziness trade-off and add recommendations.

- Improve the flow of the text by not interrupting with warning boxes.
  It's just a trade-off.
  (If we add them back, they'd be in three places!)

- Use sentence-per-line as recommended by the docs team
---
 lib/types.nix | 57 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 34 insertions(+), 23 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 9a461063d397..733acc128ff5 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1306,35 +1306,24 @@ rec {
   /**
     `types.attrsOf` *`t`*
 
-    An attribute set of where all the values are of *`t`* type. Multiple
-    definitions result in the joined attribute set.
+    _Shorthand for `types.attrsWith { lazy = false; elemType = t; }`._
 
-    ::: {.note}
-    This type is *strict* in its values, which in turn means attributes
-    cannot depend on other attributes. See `
-           types.lazyAttrsOf` for a lazy version.
-    :::
+    An attribute set where all the values are of *`t`* type.
+
+    This type is *strict* in its values, which in turn means attributes cannot depend on other attributes.
+    See `lazy` in `attrsWith`.
   */
   attrsOf = elemType: attrsWith { inherit elemType; };
 
   /**
     `types.lazyAttrsOf` *`t`*
 
-    An attribute set of where all the values are of *`t`* type. Multiple
-    definitions result in the joined attribute set. This is the lazy
-    version of `types.attrsOf
-          `, allowing attributes to depend on each other.
+    _Shorthand for `types.attrsWith { lazy = true; elemType = t; }`._
 
-    ::: {.warning}
-    This version does not fully support conditional definitions! With an
-    option `foo` of this type and a definition
-    `foo.attr = lib.mkIf false 10`, evaluating `foo ? attr` will return
-    `true` even though it should be false. Accessing the value will then
-    throw an error. For types *`t`* that have an `emptyValue` defined,
-    that value will be returned instead of throwing an error. So if the
-    type of `foo.attr` was `lazyAttrsOf (nullOr int)`, `null` would be
-    returned instead for the same `mkIf false` definition.
-    :::
+    An attribute set where all the values are of *`t`* type.
+
+    This is the lazy version of `types.attrsOf`, allowing attributes to depend on each other, at the cost of potentially containing more attributes than desirable.
+    See `lazy` in `attrsWith`.
   */
   lazyAttrsOf =
     elemType:
@@ -1346,7 +1335,9 @@ rec {
   /**
     `types.attrsWith` { *`elemType`*, *`lazy`* ? false, *`placeholder`* ? "name" }
 
-    An attribute set of where all the values are of *`elemType`* type.
+    An attribute set where all the values are of *`elemType`* type.
+
+    Multiple definitions result in the joined attribute set.
 
     **Parameters**
 
@@ -1354,7 +1345,27 @@ rec {
     : Specifies the type of the values contained in the attribute set.
 
     `lazy`
-    : Determines whether the attribute set is lazily evaluated. See: `types.lazyAttrsOf`
+    : Determines whether the set of attribute names is evaluated before or after evaluating any attribute values.
+
+      `lazy = true` is a preferable choice in principle, but requires extra effort if the option value is used in aggregate (e.g. `attrNames` or `toJSON`).
+
+      When `lazy`, the attribute names are determined by looking at the definitions without evaluating them.
+      If only a `mkIf false` occurs in an attribute, this may result in an error when the attribute value is accessed.
+
+      When `lazy` is `false`, the attribute names are determined by evaluating the definitions to see if they are `mkIf` false, but this also causes the evaluation of regular non-`mkIf` definitions.
+      Evaluating too much causes multiple problems:
+        - infinite recursion if an attribute definition depends on a sibling attribute
+        - irrelevant errors are triggered, despite an attribute not really being used
+        - performance is worse, if any of the values are expensive to evaluate
+
+      **Recommendation**
+
+      If the attribute set is used _in aggregate_ (e.g. `attrNames`, `toJSON`), use the default `lazy = false;` option, so that `mkIf` conditions are evaluated *before* the attribute names are returned.
+
+      If the attribute set is used _individually_ (e.g. `config.foo`), use `lazy = true;` so that `mkIf` conditions are evaluated *after* the attribute names are returned.
+      This will result in a more robust and efficient evaluation, as the attribute values are not evaluated until it is needed.
+
+      It possible to combine both behaviors `submodule` with `freeformType = attrsWith { lazy = false; ... }` instead of `attrsWith`, in which case the declared options are allowed to refer to each other, but *only* through the submodule's module arguments.
 
     `placeholder` (`String`, default: `name` )
     : Placeholder string in documentation for the attribute names.
