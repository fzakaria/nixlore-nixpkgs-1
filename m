From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.attrsets.recurse: init
Date: Thu, 06 Mar 2025 23:45:30 +0000
Message-ID: <387760.patch.f0ebff22a2fa@nixpkgs.nixlore.dev>
In-Reply-To: <387760@nixpkgs.nixlore.dev>
References: <387760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387760/commits/f0ebff22a2fa2aaf511072010c1cc116e0d108d5
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 96 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 95 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 191 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 180c585961d7..a8b271262ba5 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -871,6 +871,102 @@ rec {
     else
       [];
 
+  /**
+    Recursively apply `fAttrs` function to a potentially nested attribute set
+    graph’s root and branches, and apply `f` to leaf attributes. The traversal
+    is depth-first pre-order, controlled by the `isBranch` predicate.
+
+    The root of a graph is a final argument `attrs`. Every attribute value that
+    is not an attribute set or does not satisfy `isBranch` is considered a leaf.
+    Branches are always attribute sets.
+
+    # Inputs
+
+    `fAttrs :: (String -> a -> b) -> AttrSet -> c`
+
+    : Given a function and an attribute set, produce the value by applying the
+      function to the set's attribute names and values.
+
+      The first argument is a function that either recurses into a branch using
+      `fAttrs` or applies `f` to a leaf attribute.
+
+    `isBranch :: [String] -> AttrSet -> Bool`
+
+    : Given a nested attribute set's path and value, determine if recursion
+      should continue, that is, whether the value is a branch.
+
+      If the predicate returns false, `recurse` does not recurse, but instead
+      applies the `f` mapping function.
+
+      If the predicate returns true, it does recurse, and does not apply the
+      mapping function.
+
+      If `isBranch` always returns false, `recurse` behaves like a non-recursive
+      `fAttrs` function.
+
+    `f :: [String] -> a -> b`
+
+    : Given an attribute's path and value, produce the value for a leaf
+      attribute mapped with `fAttrs`.
+
+      Note that `isAttrs value` implies `isBranch path value == false`.
+
+    `attrs`
+
+    : The attribute set to recurse into.
+
+    # Type
+
+    ```
+    recurse :: ((String -> a -> b) -> AttrSet -> c) -> ([String] -> AttrSet -> Bool) -> ([String] -> a -> b) -> AttrSet -> c
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.recurse` usage example
+
+    ```nix
+    attrs = {
+      a = 1;
+      b = attrs;
+    }
+    attrsets.recurse mapAttrs
+      (path: _: length path < 3)
+      (path: value: { inherit path value; })
+      attrs
+    => {
+         a = { path = [ "a" ]; value = 1; };
+         b = {
+           a = { path = [ "b" "a" ]; value = 1; };
+           b = {
+             a = { path = [ "b" "b" "a" ]; value = 1; };
+             b = { path = [ "b" "b" "b" ]; value = attrs; };
+           };
+         };
+       }
+    attrsets.recurse (_: attrs: attrs) (_: _: throw "no recursion") (_: _: throw "no recursion") { a = { }; }
+    => { a = { }; }
+    ```
+
+    :::
+  */
+  recurse =
+    fAttrs: isBranch: f: attrs:
+    let
+      recurse' =
+        path:
+        fAttrs (
+          name: value:
+          let
+            pathToValue = path ++ [ name ];
+            valueIsBranch = isAttrs value && isBranch pathToValue value;
+            visit = if valueIsBranch then recurse' else f;
+          in
+          visit pathToValue value
+        );
+    in
+    recurse' [ ] attrs;
+
   /**
     Return the cartesian product of attribute set value combinations.
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index fde2d44e3efe..9008c6867ebf 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -68,6 +68,7 @@ let
     hasInfix
     id
     ifilter0
+    init
     isStorePath
     lazyDerivation
     length
@@ -77,6 +78,7 @@ let
     makeIncludePath
     makeOverridable
     mapAttrs
+    mapAttrsToList
     mapCartesianProduct
     matchAttrs
     mergeAttrs
@@ -1227,6 +1229,99 @@ runTests {
       expected = foldl' mergeAttrs { } list;
     };
 
+  ## code from the example
+  testRecurseExample =
+    let
+      attrs = {
+        a = 1;
+        b = attrs;
+      };
+    in
+    {
+      expr = attrsets.recurse mapAttrs (path: _: length path < 3) (path: value: {
+        inherit path value;
+      }) attrs;
+      expected = {
+        a = {
+          path = [ "a" ];
+          value = 1;
+        };
+        b = {
+          a = {
+            path = [
+              "b"
+              "a"
+            ];
+            value = 1;
+          };
+          b = {
+            a = {
+              path = [
+                "b"
+                "b"
+                "a"
+              ];
+              value = 1;
+            };
+            b = {
+              path = [
+                "b"
+                "b"
+                "b"
+              ];
+              value = attrs;
+            };
+          };
+        };
+      };
+    };
+
+  testRecurseWithId = {
+    expr =
+      attrsets.recurse (_: attrs: attrs) (_: _: throw "isBranch not needed") (_: _: throw "f not needed")
+        {
+          a.b.c = 1;
+        };
+    expected = {
+      a.b.c = 1;
+    };
+  };
+
+  testRecurseMapAttrs = {
+    expr = attrNames (
+      attrsets.recurse mapAttrs (_: v: true) (_: v: v) {
+        a = "ok";
+        b = throw "not lazy enough";
+      }
+    );
+    expected = [
+      "a"
+      "b"
+    ];
+  };
+
+  testRecurseMapAttrsToList = {
+    expr = init (
+      attrsets.recurse mapAttrsToList (_: v: true) (_: v: v) {
+        a = "a";
+        b.x = "b.x";
+        b.y = "b.y";
+        c.c.c = "c.c.c";
+        d = "d";
+        e = throw "not lazy enough";
+      }
+    );
+    expected = [
+      "a"
+      [
+        "b.x"
+        "b.y"
+      ]
+      [ [ "c.c.c" ] ]
+      "d"
+    ];
+  };
+
   # code from the example
   testRecursiveUpdateUntil = {
     expr = recursiveUpdateUntil (path: l: r: path == ["foo"]) {
