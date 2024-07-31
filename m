From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.mapDataRecursiveCond: init
Date: Wed, 31 Jul 2024 22:10:50 +0000
Message-ID: <331384.patch.20892d0738b2@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384/commits/20892d0738b29b481c9ef56c455bf1a918e595bb
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new 'mapDataRecursiveCond' function is like 'mapAttrsRecursiveCond' and additionally recurses on lists.

This function will be used with user-provided freeform variables - arbitrary combinations of
attrset, lists and values - in the upcoming secret management feature. The PR #328472 shows how it
will be used.
---
 lib/attrsets.nix   |  82 +++++++++++++++++++++++++++++++---
 lib/default.nix    |   2 +-
 lib/tests/misc.nix | 108 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 186 insertions(+), 6 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8bb4ef972fd8..f0bd17850858 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -7,11 +7,11 @@ let
   inherit (builtins) head length;
   inherit (lib.trivial) isInOldestRelease mergeAttrs warn warnIf;
   inherit (lib.strings) concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName;
-  inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl;
+  inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl imap0;
 in
 
 rec {
-  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr removeAttrs intersectAttrs;
+  inherit (builtins) attrNames listToAttrs hasAttr isAttrs isList getAttr removeAttrs intersectAttrs;
 
 
   /**
@@ -1145,8 +1145,11 @@ rec {
     Like `mapAttrs`, except that it recursively applies itself to the *leaf* attributes of a potentially-nested attribute set:
     the second argument of the function will never be an attrset.
     Also, the first argument of the mapping function is a *list* of the attribute names that form the path to the leaf attribute.
+    This function recursively applies itself to lists too, in which case the list of attribute names will contain a number representing the index.
 
-    For a function that gives you control over what counts as a leaf, see `mapAttrsRecursiveCond`.
+    For a function that gives you control over what counts as a leaf, see [`lib.attrsets.mapAttrsRecursiveCond`](#function-library-lib.attrsets.mapAttrsRecursiveCond).
+
+    For a function that recurses on lists too, see [`lib.attrsets.mapDataRecursiveCond`](#function-library-lib.attrsets.mapDataRecursiveCond)
 
     :::{#map-attrs-recursive-example .example}
     # Map over leaf attributes
@@ -1161,6 +1164,37 @@ rec {
     ```
     :::
 
+    :::{#map-attrs-recursive-example-list .example}
+    # Map over leaf attributes with lists
+
+    ```nix
+    mapAttrsRecursive (path: value: concatStringsSep "-" (path ++ [value]))
+      {
+        n = {
+          a = "A";
+          m = [
+            { b = "B"; c = "C"; }
+            { d = "D"; e = "E"; }
+          ];
+        };
+        f = "F";
+      }
+    ```
+    evaluates to
+    ```nix
+    {
+      n = {
+        a = "n-a-A";
+        m = [
+          { b = "n-m-0-b-B"; c = "n-m-0-c-C"; }
+          { d = "n-m-1-d-D"; e = "n-m-1-e-E"; }
+        ];
+      };
+      f = "f-F";
+    }
+    ```
+    :::
+
     # Type
     ```
     mapAttrsRecursive :: ([String] -> a -> b) -> AttrSet -> AttrSet
@@ -1173,12 +1207,15 @@ rec {
 
 
   /**
-    Like `mapAttrsRecursive`, but it takes an additional predicate that tells it whether to recurse into an attribute set.
+    Like [`lib.attrsets.mapAttrsRecursive`](#function-library-lib.attrsets.mapAttrsRecursive), but
+    it takes an additional predicate that tells it whether to recurse into an attribute set.
     If the predicate returns false, `mapAttrsRecursiveCond` does not recurse, but instead applies the mapping function.
     If the predicate returns true, it does recurse, and does not apply the mapping function.
 
+    For a function that recurses on lists too, see [`lib.attrsets.mapDataRecursiveCond`](#function-library-lib.attrsets.mapDataRecursiveCond)
+
     :::{#map-attrs-recursive-cond-example .example}
-    # Map over an leaf attributes defined by a condition
+    # Map over leaf attributes defined by a condition
 
     Map derivations to their `name` attribute.
     Derivatons are identified as attribute sets that contain `{ type = "derivation"; }`.
@@ -1209,6 +1246,41 @@ rec {
     in
     recurse [ ] set;
 
+  /**
+    Like [`lib.attrsets.mapAttrsRecursiveCond`](#function-library-lib.attrsets.mapAttrsRecursiveCond) but also recurses on lists. In other words it recurses over an arbitrary nesting of attrsets and lists.
+
+    :::{#map-data-recursive-cond-example .example}
+    # Map over leaf attributes defined by a condition
+
+    Map derivations to their `name` attribute.
+    Derivatons are identified as attribute sets that contain `{ type = "derivation"; }`.
+    ```nix
+    mapDataRecursiveCond
+      (as: !(as ? "type" && as.type == "derivation"))
+      (x: x.name)
+      data
+    ```
+    :::
+
+    # Type
+    ```
+    mapDataRecursiveCond :: (AttrSet -> Bool) -> ([String] -> a -> b) -> Data -> Data
+    ```
+  */
+  mapDataRecursiveCond =
+    cond:
+    f:
+    data:
+    let
+      recurse = path: val:
+        if isAttrs val && cond val
+        then mapAttrs (n: v: recurse (path ++ [n]) v) val
+        else if isList val && cond val
+        then imap0 (i: v: recurse (path ++ [i]) v) val
+        else f path val;
+    in
+      recurse [] data;
+
 
   /**
     Generate an attribute set by mapping a function over a list of
diff --git a/lib/default.nix b/lib/default.nix
index 63a31101eee7..d6aa937c7e99 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -84,7 +84,7 @@ let
       getAttrFromPath attrVals attrNames attrValues getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
-      mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
+      mapAttrsRecursiveCond mapDataRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs mergeAttrsList overrideExisting showAttrPath getOutput getFirstOutput
       getBin getLib getStatic getDev getInclude getMan chooseDevOutputs zipWithNames zip
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d59f5586b82d..43722f83b544 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -74,6 +74,9 @@ let
     makeIncludePath
     makeOverridable
     mapAttrs
+    mapAttrsRecursive
+    mapAttrsRecursiveCond
+    mapDataRecursiveCond
     mapCartesianProduct
     matchAttrs
     mergeAttrs
@@ -2461,4 +2464,109 @@ runTests {
     };
     expected = "c";
   };
+
+  testMapAttrRecursiveDoc = {
+    expr = mapAttrsRecursive (path: value: concatStringsSep "-" (path ++ [value])) {
+      n = {
+        a = "A";
+        m = {
+          b = "B";
+          c = "C";
+        };
+      };
+      d = "D";
+    };
+
+    expected = {
+      n = {
+        a = "n-a-A";
+        m = {
+          b = "n-m-b-B";
+          c = "n-m-c-C";
+        };
+      };
+      d = "d-D";
+    };
+  };
+
+  testMapAttrRecursiveCondTraverseAll = {
+    expr =
+      let
+        attr = {
+          a = 0;
+          b = 1;
+          c = [ 0 1 ];
+          d = [ { a = 0; } ];
+          e = { a = 0; };
+        };
+      in
+        mapAttrsRecursiveCond (x: true) (path: x: path) (
+          attr
+          // { nestedAttr = attr; }
+          // { nestedList = [ attr attr ]; }
+        );
+    expected = {
+      a = [ "a" ];
+      b = [ "b" ];
+      c = [ "c" ];
+      d = [ "d" ];
+      e = { a = [ "e" "a" ]; };
+      nestedAttr = {
+        a = [ "nestedAttr" "a" ];
+        b = [ "nestedAttr" "b" ];
+        c = [ "nestedAttr" "c" ];
+        d = [ "nestedAttr" "d" ];
+        e = { a = [ "nestedAttr" "e" "a" ]; };
+      };
+      nestedList = [ "nestedList" ];
+    };
+  };
+
+  testMapDataRecursiveCondTraverseAll = {
+    expr =
+      let
+        attr = {
+          a = 0;
+          b = 1;
+          c = [ 0 1 ];
+          d = [ { a = 0; } ];
+          e = { a = 0; };
+        };
+      in
+        mapDataRecursiveCond (x: true) (path: x: path) (
+          attr
+          // { nestedAttr = attr; }
+          // { nestedList = [ attr attr ]; }
+        );
+    expected = {
+      a = [ "a" ];
+      b = [ "b" ];
+      c = [ [ "c" 0 ] [ "c" 1 ] ];
+      d = [ { a = [ "d" 0 "a" ]; } ];
+      e = { a = [ "e" "a" ]; };
+      nestedAttr = {
+        a = [ "nestedAttr" "a" ];
+        b = [ "nestedAttr" "b" ];
+        c = [ [ "nestedAttr" "c" 0 ] [ "nestedAttr" "c" 1 ] ];
+        d = [ { a = [ "nestedAttr" "d" 0 "a" ]; } ];
+        e = { a = [ "nestedAttr" "e" "a" ]; };
+      };
+      nestedList = [
+        {
+          a = [ "nestedList" 0 "a" ];
+          b = [ "nestedList" 0 "b" ];
+          c = [ [ "nestedList" 0 "c" 0 ] [ "nestedList" 0 "c" 1 ] ];
+          d = [ { a = [ "nestedList" 0 "d" 0 "a" ]; } ];
+          e = { a = [ "nestedList" 0 "e" "a" ]; };
+        }
+        {
+          a = [ "nestedList" 1 "a" ];
+          b = [ "nestedList" 1 "b" ];
+          c = [ [ "nestedList" 1 "c" 0 ] [ "nestedList" 1 "c" 1 ] ];
+          d = [ { a = [ "nestedList" 1 "d" 0 "a" ]; } ];
+          e = { a = [ "nestedList" 1 "e" "a" ]; };
+        }
+      ];
+    };
+  };
 }
