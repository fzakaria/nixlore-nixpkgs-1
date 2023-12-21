From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.attrsets.recursiveFilterAttrsTopDown: alias recursiveFilterAttrs
Date: Thu, 21 Dec 2023 01:08:07 +0000
Message-ID: <275753.patch.ea85e57546b2@nixpkgs.nixlore.dev>
In-Reply-To: <275753@nixpkgs.nixlore.dev>
References: <275753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275753/commits/ea85e57546b2fa531d971a146e51dac89ea07c0b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another version of filterAttrsRecursive that works from the
bottom up, which will be introduced in the next commit
---
 lib/attrsets.nix   | 15 ++++++++++-----
 lib/default.nix    |  3 ++-
 lib/tests/misc.nix |  8 ++++----
 3 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 16b5bf5c7043..7486e2caef00 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -419,16 +419,21 @@ rec {
     set:
     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
 
+  /*
+    An alias for [`filterAttrsRecursiveTopDown`](#function-library-lib.attrsets.filterAttrsRecursiveTopDown).
+  */
+  filterAttrsRecursive = filterAttrsRecursiveTopDown;
+
   /*
     Filter an attribute set recursively by removing all attributes for which the given predicate returns `false`.
 
     More precisely, for each attribute:
     - Only include the attribute if the predicate returns `true` for this attribute.
     - If the attribute is included and its value is an attribute set itself,
-      replace it with the result of calling `filterAttrsRecursive` on it.
+      replace it with the result of calling `filterAttrsRecursiveTopDown` on it.
 
     Example:
-      filterAttrsRecursive (n: v: v != null && v != {}) {
+      filterAttrsRecursiveTopDown (n: v: v != null && v != {}) {
         foo = null;
         bar = {
           baz = null;
@@ -445,9 +450,9 @@ rec {
       }
 
     Type:
-      filterAttrsRecursive :: (String -> Any -> Bool) -> AttrSet -> AttrSet
+      filterAttrsRecursiveTopDown :: (String -> Any -> Bool) -> AttrSet -> AttrSet
   */
-  filterAttrsRecursive =
+  filterAttrsRecursiveTopDown =
     # Predicate taking an attribute name and an attribute value, which returns `true` to include the attribute, or `false` to exclude the attribute.
     pred:
     # The attribute set to filter
@@ -457,7 +462,7 @@ rec {
         let v = set.${name}; in
         if pred name v then [
           (nameValuePair name (
-            if isAttrs v then filterAttrsRecursive pred v
+            if isAttrs v then filterAttrsRecursiveTopDown pred v
             else v
           ))
         ] else []
diff --git a/lib/default.nix b/lib/default.nix
index f6c94ae91634..cf3069fee27e 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -80,7 +80,8 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
+      filterAttrsRecursive filterAttrsRecursiveTopDown
+      foldlAttrs foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 7d848adf67c4..e03b8be04fb1 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -878,8 +878,8 @@ runTests {
       expected = foldl' mergeAttrs { } list;
     };
 
-  testFilterAttrsRecursiveExample = {
-    expr = attrsets.filterAttrsRecursive (n: v: v != null && v != {}) {
+  testFilterAttrsRecursiveTopDownExample = {
+    expr = attrsets.filterAttrsRecursiveTopDown (n: v: v != null && v != {}) {
       foo = null;
       bar = {
         baz = null;
@@ -896,8 +896,8 @@ runTests {
     };
   };
 
-  testFilterAttrsRecursiveLazy = testingDeepEval (
-    attrsets.filterAttrsRecursive (n: v: v.keep or true) {
+  testFilterAttrsRecursiveTopDownLazy = testingDeepEval (
+    attrsets.filterAttrsRecursiveTopDown (n: v: v.keep or true) {
       foo = {
         keep = false;
         error = throw "This should not be evaluated";
