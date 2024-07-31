From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.recursiveCollect: init
Date: Wed, 31 Jul 2024 20:43:11 +0000
Message-ID: <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
In-Reply-To: <331375@nixpkgs.nixlore.dev>
References: <331375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331375/commits/b32beea79aa8b6a5613cb20138569a66682aeabc
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new 'recursiveCollect' function is like 'collect' while additionally descending into lists.

This function will be used with user-provided freeform variables - arbitrary combinations of
attrset, lists and values - in the upcoming secret management feature. The PR #328472 shows how it
will be used.
---
 lib/attrsets.nix   | 76 +++++++++++++++++++++++++++++++++++++++++-----
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 59 +++++++++++++++++++++++++++++++++++
 3 files changed, 129 insertions(+), 8 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8bb4ef972fd8..bc44d78de115 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -11,7 +11,7 @@ let
 in
 
 rec {
-  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr removeAttrs intersectAttrs;
+  inherit (builtins) attrNames listToAttrs hasAttr isAttrs isList getAttr removeAttrs intersectAttrs;
 
 
   /**
@@ -826,10 +826,10 @@ rec {
 
 
   /**
-    Recursively collect sets that verify a given predicate named `pred`
-    from the set `attrs`. The recursion is stopped when the predicate is
-    verified.
+    Recursively collect sets that verify a given predicate named `pred` from the set arbitrary
+    nested set `attrs`. The recursion is stopped when the predicate is verified.
 
+    Does not descend into lists. For a version that does, see [`lib.attrsets.recursiveCollect`](#function-library-lib.attrsets.recursiveCollect)
 
     # Inputs
 
@@ -856,10 +856,16 @@ rec {
     => [["b"] [1]]
 
     collect (x: x ? outPath)
-       { a = { outPath = "a/"; }; b = { outPath = "b/"; }; }
-    => [{ outPath = "a/"; } { outPath = "b/"; }]
+      {
+        a = { outPath = "a/"; };
+        b.b = { outPath = "b/"; };
+        c = [ { outPath = "c/"; } ];
+      }
+    => [
+      { outPath = "a/"; }
+      { outPath = "b/"; }
+    ]
     ```
-
     :::
   */
   collect =
@@ -872,6 +878,62 @@ rec {
     else
       [];
 
+
+  /**
+    Recursively collect sets that verify a given predicate named `pred` from the arbitrary nesting of
+    sets and lists `attrs`. The recursion is stopped when the predicate is verified.
+
+    In other words, it behaves like [`lib.attrsets.collect`](#function-library-lib.attrsets.collect) but also recurses on lists.
+
+    # Inputs
+
+    `pred`
+
+    : Given an attribute's value, determine if recursion should stop.
+
+    `attrs`
+
+    : The arbitrary nesting of sets and lists to recursively collect from.
+
+    # Type
+
+    ```
+    collect :: (AttrSet -> Bool) -> AttrSet -> [x]
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.recursiveCollect` usage example
+
+    ```nix
+    collect (x: x ? outPath)
+      {
+        a = { outPath = "a/"; };
+        b.b = { outPath = "b/"; };
+        c = [
+          { outPath = "c/"; }
+        ];
+      }
+    => [
+      { outPath = "a/"; }
+      { outPath = "b/"; }
+      { outPath = "c/"; }
+    ]
+    ```
+    :::
+  */
+  recursiveCollect =
+  pred:
+  attrs:
+    if pred attrs then
+      [ attrs ]
+    else if isAttrs attrs then
+      concatMap (recursiveCollect pred) (attrValues attrs)
+    else if isList attrs then
+      concatMap (recursiveCollect pred) attrs
+    else
+      [];
+
   /**
     Return the cartesian product of attribute set value combinations.
 
diff --git a/lib/default.nix b/lib/default.nix
index 63a31101eee7..60bec4d6de6b 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -82,7 +82,7 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrNames attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
+      filterAttrsRecursive foldlAttrs foldAttrs collect recursiveCollect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d59f5586b82d..2d9381d0fc12 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -35,6 +35,8 @@ let
     callPackageWith
     cartesianProduct
     cli
+    collect
+    recursiveCollect
     composeExtensions
     composeManyExtensions
     concatLines
@@ -61,6 +63,7 @@ let
     getLicenseFromSpdxIdOr
     groupBy
     groupBy'
+    hasAttr
     hasAttrByPath
     hasInfix
     id
@@ -1217,6 +1220,62 @@ runTests {
     attrsToList { someFunc= a: a + 1;}
   );
 
+  testCollect = {
+    expr = collect (x: x ? "collect-me") {
+      a.collect-me = "a";
+      a.other-attr = "other";
+      b = "b";
+      c.c.collect-me = "c.c";
+      d = [ { a.collect-me = "d.0.a"; } ];
+    };
+    expected = [
+      { collect-me = "a";
+        other-attr = "other";
+      }
+      { collect-me = "c.c"; }
+    ];
+  };
+
+  testCollectDoc = {
+    expr = collect (x: x ? "outPath") {
+      a = { outPath = "a/"; };
+      b.b = { outPath = "b/"; };
+      c = [ { outPath = "c/"; } ];
+    };
+    expected = [
+      { outPath = "a/"; }
+      { outPath = "b/"; }
+    ];
+  };
+
+  testRecursiveCollect = {
+    expr = recursiveCollect (x: x ? "collect-me") {
+      a.collect-me = "a";
+      a.other-attr = "other";
+      b = "b";
+      c.c.collect-me = "c.c";
+      d = [ { a.collect-me = "d.0.a"; } ];
+    };
+    expected = [
+      { collect-me = "a"; other-attr = "other"; }
+      { collect-me = "c.c"; }
+      { collect-me = "d.0.a"; }
+    ];
+  };
+
+  testRecursiveCollectDoc = {
+    expr = recursiveCollect (x: x ? "outPath") {
+      a = { outPath = "a/"; };
+      b.b = { outPath = "b/"; };
+      c = [ { outPath = "c/"; } ];
+    };
+    expected = [
+      { outPath = "a/"; }
+      { outPath = "b/"; }
+      { outPath = "c/"; }
+    ];
+  };
+
 # GENERATORS
 # these tests assume attributes are converted to lists
 # in alphabetical order
