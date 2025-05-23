From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/types: Edit docs
Date: Fri, 23 May 2025 10:57:25 +0000
Message-ID: <410113.patch.52c64717c3b7@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113/commits/52c64717c3b70246a33db40b23c9573e7177ea52
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
---
 doc/redirects.json |  3 +++
 lib/types.nix      | 14 +++++++-------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index c9a894bffd84..7cd00e203a37 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -840,6 +840,9 @@
   "ex-submodule-attrsof-definition": [
     "index.html#ex-submodule-attrsof-definition"
   ],
+  "sec-option-types-composed-attrsWith-lazy": [
+    "index.html#sec-option-types-composed-attrsWith-lazy"
+  ],
   "sec-generators": [
     "index.html#sec-generators"
   ],
diff --git a/lib/types.nix b/lib/types.nix
index 733acc128ff5..04ad12e9bd32 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1311,7 +1311,7 @@ rec {
     An attribute set where all the values are of *`t`* type.
 
     This type is *strict* in its values, which in turn means attributes cannot depend on other attributes.
-    See `lazy` in `attrsWith`.
+    See [`lazy` in `attrsWith`](#sec-option-types-composed-attrsWith-lazy).
   */
   attrsOf = elemType: attrsWith { inherit elemType; };
 
@@ -1323,7 +1323,7 @@ rec {
     An attribute set where all the values are of *`t`* type.
 
     This is the lazy version of `types.attrsOf`, allowing attributes to depend on each other, at the cost of potentially containing more attributes than desirable.
-    See `lazy` in `attrsWith`.
+    See [`lazy` in `attrsWith`](#sec-option-types-composed-attrsWith-lazy).
   */
   lazyAttrsOf =
     elemType:
@@ -1337,19 +1337,19 @@ rec {
 
     An attribute set where all the values are of *`elemType`* type.
 
-    Multiple definitions result in the joined attribute set.
+    Multiple definitions will be merged in the resulting attribute set.
 
     **Parameters**
 
     `elemType` (Required)
     : Specifies the type of the values contained in the attribute set.
 
-    `lazy`
+    [`lazy`]{#sec-option-types-composed-attrsWith-lazy}
     : Determines whether the set of attribute names is evaluated before or after evaluating any attribute values.
 
       `lazy = true` is a preferable choice in principle, but requires extra effort if the option value is used in aggregate (e.g. `attrNames` or `toJSON`).
 
-      When `lazy`, the attribute names are determined by looking at the definitions without evaluating them.
+      When `lazy` is `true`, the attribute names are determined by looking at the definitions without evaluating them.
       If only a `mkIf false` occurs in an attribute, this may result in an error when the attribute value is accessed.
 
       When `lazy` is `false`, the attribute names are determined by evaluating the definitions to see if they are `mkIf` false, but this also causes the evaluation of regular non-`mkIf` definitions.
@@ -1360,10 +1360,10 @@ rec {
 
       **Recommendation**
 
-      If the attribute set is used _in aggregate_ (e.g. `attrNames`, `toJSON`), use the default `lazy = false;` option, so that `mkIf` conditions are evaluated *before* the attribute names are returned.
+      If the attribute set is used _in aggregate_ (e.g. `attrNames`, `toJSON`), use the default `lazy = false;`, so that `mkIf` conditions are evaluated *before* the attribute names are returned.
 
       If the attribute set is used _individually_ (e.g. `config.foo`), use `lazy = true;` so that `mkIf` conditions are evaluated *after* the attribute names are returned.
-      This will result in a more robust and efficient evaluation, as the attribute values are not evaluated until it is needed.
+      This will be more robust and efficient, as the attribute values are not computed until it is needed.
 
       It possible to combine both behaviors `submodule` with `freeformType = attrsWith { lazy = false; ... }` instead of `attrsWith`, in which case the declared options are allowed to refer to each other, but *only* through the submodule's module arguments.
 
