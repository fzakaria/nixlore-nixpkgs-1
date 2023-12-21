From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.attrsets.filterAttrsRecursiveBottomUp: init
Date: Thu, 21 Dec 2023 01:08:08 +0000
Message-ID: <275753.patch.0a94eb3569ea@nixpkgs.nixlore.dev>
In-Reply-To: <275753@nixpkgs.nixlore.dev>
References: <275753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275753/commits/0a94eb3569eaa528138b4ea3d141e28fa819f67f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 57 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 23 +++++++++++++++++++
 3 files changed, 81 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 7486e2caef00..05d1b500a13f 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -432,6 +432,10 @@ rec {
     - If the attribute is included and its value is an attribute set itself,
       replace it with the result of calling `filterAttrsRecursiveTopDown` on it.
 
+    Compared to [`filterAttrsRecursiveBottomUp`](#function-library-lib.attrsets.filterAttrsRecursiveBottomUp):
+    - This function allows the predicate to stop the recursion based on the value.
+    - The result of this function can have attribute paths that don't satisfy the predicate.
+
     Example:
       filterAttrsRecursiveTopDown (n: v: v != null && v != {}) {
         foo = null;
@@ -469,6 +473,59 @@ rec {
       ) (attrNames set)
     );
 
+  /*
+    Filter an attribute set recursively by removing all attributes for which the given predicate returns `false`.
+
+    More precisely, for each attribute:
+    - If the attribute value is an attribute set itself,
+      replace it with the result of calling `filterAttrsRecursiveTopDown` on it.
+    - Only include the attribute if the predicate returns `true` for this attribute
+      with the potentially replaced attribute value of the previous step.
+
+    Compared to [`filterAttrsRecursiveTopDown`](#function-library-lib.attrsets.filterAttrsRecursiveTopDown):
+    - This function makes all attribute paths of the result satisfy the predicate.
+    - This function doesn't allow the predicate to stop the recursion based on the value.
+
+    Example:
+      filterAttrsRecursiveBottomUp (n: v: v != null && v != {}) {
+        foo = null;
+        bar = {
+          baz = null;
+          qux = {
+            quux = null;
+            corge = { };
+          };
+        };
+      }
+      => { }
+
+    Type:
+      filterAttrsRecursiveBottomUp :: (String -> Any -> Bool) -> AttrSet -> AttrSet
+  */
+  filterAttrsRecursiveBottomUp =
+    # Predicate taking an attribute name and an attribute value, which returns `true` to include the attribute, or `false` to exclude the attribute.
+    pred:
+    # The attribute set to filter.
+    attrs:
+    listToAttrs (
+      concatMap (name:
+        let
+          value = attrs.${name};
+          newValue =
+            if isAttrs value then
+              filterAttrsRecursiveBottomUp pred value
+            else
+              value;
+        in
+        if pred name newValue then
+          [
+            (nameValuePair name newValue)
+          ]
+        else
+          [ ]
+      ) (attrNames attrs)
+    );
+
    /*
     Like [`lib.lists.foldl'`](#function-library-lib.lists.foldl-prime) but for attribute sets.
     Iterates over every name-value pair in the given attribute set.
diff --git a/lib/default.nix b/lib/default.nix
index cf3069fee27e..7a264cb0b338 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -80,7 +80,7 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive filterAttrsRecursiveTopDown
+      filterAttrsRecursive filterAttrsRecursiveTopDown filterAttrsRecursiveBottomUp
       foldlAttrs foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e03b8be04fb1..0b524fe9a4bd 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -909,6 +909,29 @@ runTests {
     }
   );
 
+  testFilterAttrsRecursiveBottomUpExample = {
+    expr = attrsets.filterAttrsRecursiveBottomUp (n: v: v != null && v != {}) {
+      foo = null;
+      bar = {
+        baz = null;
+        qux = {
+          quux = null;
+          corge = { };
+        };
+      };
+    };
+    expected = { };
+  };
+
+  testFilterAttrsRecursiveBottomUpStrict = testingDeepThrow (
+    attrsets.filterAttrsRecursiveBottomUp (n: v: v.keep or true) {
+      foo = {
+        keep = false;
+        error = throw "This should be evaluated";
+      };
+    }
+  );
+
   # code from the example
   testRecursiveUpdateUntil = {
     expr = recursiveUpdateUntil (path: l: r: path == ["foo"]) {
