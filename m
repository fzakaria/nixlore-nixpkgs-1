From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/attrsets: add `filterAttrsRecursiveCond`
Date: Thu, 08 Aug 2024 23:41:05 +0000
Message-ID: <333323.patch.ee85fba58f31@nixpkgs.nixlore.dev>
In-Reply-To: <333323@nixpkgs.nixlore.dev>
References: <333323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333323/commits/ee85fba58f317286ac6c1ef6b8183621237f2dab
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like `filterAttrsRecursive`, but allows specifying a condition for
whether to continue recursing deeper.

This enables recursive filtering without also filtering the content of
special attrsets, such as options or derivations.

Inspired by `mapAttrsrecursiveCond`.
---
 lib/attrsets.nix   | 68 ++++++++++++++++++++++++++++++++++++++++++++--
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 41 ++++++++++++++++++++++++++++
 3 files changed, 107 insertions(+), 4 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 65eb882afe2f..128c47b532ee 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -690,7 +690,67 @@ rec {
 
     :::
   */
-  filterAttrsRecursive =
+  filterAttrsRecursive = filterAttrsRecursiveCond (as: true);
+
+  /**
+    Like `filterAttrsRecursive`, but it takes an additional predicate that tells it whether to recurse into an attribute set.
+    If the predicate returns false, `filterAttrsRecursiveCond` does not recurse, but instead applies the filter function.
+    If the predicate returns true, it does recurse, and does not apply the filter function.
+
+    Note: the attrset is filtered top-down, first testing the predicate on "branch" attrs
+    before recursing towards leaf values.
+    This is different to `mapAttrsRecursive` and `mapAttrsRecursiveCond`, which only apply the mapping function to leaf nodes.
+
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.filterAttrsRecursiveCond` usage example
+
+    ```nix
+    filterAttrsRecursiveCond
+      (as: ! lib.isDerivation as)
+      (_: v: lib.isDerivation v -> v.name == "hello")
+      {
+        foo = {
+          type = "derivation";
+          name = "hello";
+        };
+        bar = {
+          type = "derivation";
+          name = "bar";
+        };
+        hello.world = {
+          type = "derivation";
+          name = "hello";
+          nester.attr = null;
+        };
+        foobar.baz = {
+          type = "derivation";
+          name = "baz";
+          nester.attr = null;
+        };
+      };
+    => {
+      foo = {
+        type = "derivation";
+        name = "hello";
+      };
+      hello.world = {
+        type = "derivation";
+        name = "hello";
+        nester.attr = null;
+      };
+      foobar = { };
+    ```
+    :::
+
+    # Type
+    ```
+    filterAttrsRecursiveCond :: (AttrSet -> Bool) -> (String -> Any -> Bool) -> AttrSet -> AttrSet
+    ```
+  */
+  filterAttrsRecursiveCond =
+    cond:
     pred:
     set:
     listToAttrs (
@@ -698,8 +758,10 @@ rec {
         let v = set.${name}; in
         if pred name v then [
           (nameValuePair name (
-            if isAttrs v then filterAttrsRecursive pred v
-            else v
+            if isAttrs v && cond v then
+              filterAttrsRecursiveCond cond pred v
+            else
+              v
           ))
         ] else []
       ) (attrNames set)
diff --git a/lib/default.nix b/lib/default.nix
index 63a31101eee7..14f0d6d09f3f 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -82,7 +82,7 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrNames attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
+      filterAttrsRecursive filterAttrsRecursiveCond foldlAttrs foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 714b38bdca26..6e31847b417d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -47,6 +47,7 @@ let
     evalModules
     filter
     filterAttrsRecursive
+    filterAttrsRecursiveCond
     fix
     fold
     foldAttrs
@@ -1136,6 +1137,46 @@ runTests {
     };
   };
 
+  # The example filters for derivations named "hello"
+  testFilterAttrsRecursiveCondExample = {
+    expr =
+      filterAttrsRecursiveCond
+      (as: ! lib.isDerivation as)
+      (_: v: lib.isDerivation v -> v.name == "hello")
+      {
+        foo = {
+          type = "derivation";
+          name = "hello";
+        };
+        bar = {
+          type = "derivation";
+          name = "bar";
+        };
+        hello.world = {
+          type = "derivation";
+          name = "hello";
+          nester.attr = null;
+        };
+        foobar.baz = {
+          type = "derivation";
+          name = "baz";
+          nester.attr = null;
+        };
+      };
+    expected = {
+      foo = {
+        type = "derivation";
+        name = "hello";
+      };
+      hello.world = {
+        type = "derivation";
+        name = "hello";
+        nester.attr = null;
+      };
+      foobar = { };
+    };
+  };
+
   testMergeAttrsListExample1 = {
     expr = attrsets.mergeAttrsList [ { a = 0; b = 1; } { c = 2; d = 3; } ];
     expected = { a = 0; b = 1; c = 2; d = 3; };
