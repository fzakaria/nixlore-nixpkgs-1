From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.attrsets.recursiveFilterAttrs: Improve documentation and add tests
Date: Thu, 21 Dec 2023 01:08:06 +0000
Message-ID: <275753.patch.8cf93701eb5c@nixpkgs.nixlore.dev>
In-Reply-To: <275753@nixpkgs.nixlore.dev>
References: <275753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275753/commits/8cf93701eb5cb47e4b4be9f0c523d4250fbcaaee
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 31 ++++++++++++++++++++++++-------
 lib/tests/misc.nix | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 99b686918453..16b5bf5c7043 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -419,16 +419,33 @@ rec {
     set:
     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
 
+  /*
+    Filter an attribute set recursively by removing all attributes for which the given predicate returns `false`.
 
-  /* Filter an attribute set recursively by removing all attributes for
-     which the given predicate return false.
+    More precisely, for each attribute:
+    - Only include the attribute if the predicate returns `true` for this attribute.
+    - If the attribute is included and its value is an attribute set itself,
+      replace it with the result of calling `filterAttrsRecursive` on it.
 
-     Example:
-       filterAttrsRecursive (n: v: v != null) { foo = { bar = null; }; }
-       => { foo = {}; }
+    Example:
+      filterAttrsRecursive (n: v: v != null && v != {}) {
+        foo = null;
+        bar = {
+          baz = null;
+          qux = {
+            quux = null;
+            corge = { };
+          };
+        };
+      }
+      => {
+        bar = {
+          qux = { };
+        };
+      }
 
-     Type:
-       filterAttrsRecursive :: (String -> Any -> Bool) -> AttrSet -> AttrSet
+    Type:
+      filterAttrsRecursive :: (String -> Any -> Bool) -> AttrSet -> AttrSet
   */
   filterAttrsRecursive =
     # Predicate taking an attribute name and an attribute value, which returns `true` to include the attribute, or `false` to exclude the attribute.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index cf7fa9f2e284..7d848adf67c4 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -25,6 +25,7 @@ let
     expected = true;
   };
   testingDeepThrow = expr: testingThrow (builtins.deepSeq expr expr);
+  testingDeepEval = expr: testingEval (builtins.deepSeq expr expr);
 
   testSanitizeDerivationName = { name, expected }:
   let
@@ -877,6 +878,37 @@ runTests {
       expected = foldl' mergeAttrs { } list;
     };
 
+  testFilterAttrsRecursiveExample = {
+    expr = attrsets.filterAttrsRecursive (n: v: v != null && v != {}) {
+      foo = null;
+      bar = {
+        baz = null;
+        qux = {
+          quux = null;
+          corge = { };
+        };
+      };
+    };
+    expected = {
+      bar = {
+        qux = { };
+      };
+    };
+  };
+
+  testFilterAttrsRecursiveLazy = testingDeepEval (
+    attrsets.filterAttrsRecursive (n: v: v.keep or true) {
+      foo = {
+        keep = false;
+        error = throw "This should not be evaluated";
+      };
+      bar.baz = {
+        keep = false;
+        error = throw "This should not be evaluated";
+      };
+    }
+  );
+
   # code from the example
   testRecursiveUpdateUntil = {
     expr = recursiveUpdateUntil (path: l: r: path == ["foo"]) {
