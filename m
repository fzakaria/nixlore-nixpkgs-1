From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib: add `lib.attrsets.collect'`
Date: Mon, 16 Sep 2024 15:21:47 +0000
Message-ID: <342330.patch.bbf2f01bf0c3@nixpkgs.nixlore.dev>
In-Reply-To: <342330@nixpkgs.nixlore.dev>
References: <342330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342330/commits/bbf2f01bf0c36506595da0d8df6ce416fd837c2d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 64 +++++++++++++++++++++++++++++++++++++++++++---
 lib/default.nix    |  1 +
 lib/tests/misc.nix | 53 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 114 insertions(+), 4 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8482887023f7..2396f20375ba 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -492,11 +492,11 @@ rec {
                 + "update an attribute inside of it."
               );
 
-          # We get the final result by applying all the updates on this level
-          # after having applied all the nested updates
-          # We use foldl instead of foldl' so that in case of multiple updates,
-          # intermediate values aren't evaluated if not needed
         in
+        # We get the final result by applying all the updates on this level
+        # after having applied all the nested updates
+        # We use foldl instead of foldl' so that in case of multiple updates,
+        # intermediate values aren't evaluated if not needed
         foldl (acc: el: el.update acc) withNestedMods split.right;
 
     in
@@ -871,6 +871,62 @@ rec {
     else
       [ ];
 
+  /**
+    Recursively collect sets that verify a given predicate named `pred`
+    from the set `attrs`. The recursion is stopped when the predicate is
+    verified. This version of `collect` also collects the attribute paths
+    of the items.
+
+    # Inputs
+
+    `pred`
+
+    : Given an attribute's value, determine if recursion should stop.
+
+    `attrs`
+
+    : The attribute set to recursively collect.
+
+    # Type
+
+    ```
+    collect' :: (AttrSet -> Bool) -> AttrSet -> [{ path :: [ String ], value :: x }]
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.collect'` usage example
+
+    ```nix
+    collect' isList { a = { b = ["b"]; }; c = [1]; }
+    => [
+      { path = [ "a" "b" ]; value = [ "b" ];
+      { path = [ "c" ]; value = [ 1 ]; }
+    ]
+
+    collect (x: x ? outPath)
+       { a = { outPath = "a/"; }; b = { outPath = "b/"; }; }
+    => [
+      { path = [ "a" ]; value = { outPath = "a/"; }; }
+      { path = [ "b" ]; value = { outPath = "b/"; }; }
+    ]
+    ```
+
+    :::
+  */
+  collect' =
+    let
+      collect'' =
+        path: pred: value:
+        if pred value then
+          [ { inherit path value; } ]
+        else if isAttrs value then
+          concatMap ({ name, value }: collect'' (path ++ [ name ]) pred value) (attrsToList value)
+        else
+          [ ];
+    in
+    collect'' [ ];
+
   /**
     Return the cartesian product of attribute set value combinations.
 
diff --git a/lib/default.nix b/lib/default.nix
index e671fcf9546d..f13b74959029 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -198,6 +198,7 @@ let
         foldlAttrs
         foldAttrs
         collect
+        collect'
         nameValuePair
         mapAttrs
         mapAttrs'
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 9c85991829c7..7ff37cbe3fcd 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -36,6 +36,7 @@ let
     cartesianProduct
     cli
     collect
+    collect'
     composeExtensions
     composeManyExtensions
     concatLines
@@ -323,6 +324,58 @@ runTests {
     ];
   };
 
+  testCollect' = {
+    expr = [
+      (collect' (x: x ? special) {
+        a.b.c.special = true;
+        x.y.z.special = false;
+      })
+      (collect' (x: x == 1) {
+        a = 1;
+        b = 2;
+        c = 3;
+        d.inner = 1;
+      })
+    ];
+    expected = [
+      [
+        {
+          path = [
+            "a"
+            "b"
+            "c"
+          ];
+          value = {
+            special = true;
+          };
+        }
+        {
+          path = [
+            "x"
+            "y"
+            "z"
+          ];
+          value = {
+            special = false;
+          };
+        }
+      ]
+      [
+        {
+          path = [ "a" ];
+          value = 1;
+        }
+        {
+          path = [
+            "d"
+            "inner"
+          ];
+          value = 1;
+        }
+      ]
+    ];
+  };
+
   testComposeExtensions = {
     expr =
       let
