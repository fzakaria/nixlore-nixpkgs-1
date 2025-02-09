From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib: add tests for lib.fallback
Date: Sun, 09 Feb 2025 11:27:51 +0000
Message-ID: <380605.patch.a668d9d3adbf@nixpkgs.nixlore.dev>
In-Reply-To: <380605@nixpkgs.nixlore.dev>
References: <380605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380605/commits/a668d9d3adbff5b4dc020d9ddaf19f36f249c67c
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 41 +++++++++++++++++++++++++++++++++++++++++
 lib/trivial.nix    | 26 ++++++++++++++++++--------
 2 files changed, 59 insertions(+), 8 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 7618fd23383d..1621cea25870 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -22,6 +22,7 @@ let
   lib = import ../default.nix;
 
   inherit (lib)
+    fallback
     allUnique
     and
     attrNames
@@ -2612,4 +2613,44 @@ runTests {
     };
     expected = "c";
   };
+
+  # Tests for lib.fallback
+  # Truthy
+  testFallbackTruthyString = {
+    expr = fallback "default" null;
+    expected = "default";
+  };
+  testFallbackTruthyList = {
+    expr = fallback [ 1 2 3 ] null;
+    expected = [ 1 2 3 ];
+  };
+  testFallbackTruthyAttrs = {
+    expr = fallback { foo = "bar"; } null;
+    expected = { foo = "bar"; };
+  };
+  testFallbackTruthyBool= {
+    expr = fallback true null;
+    expected = true;
+  };
+  # Falsey
+  testFallbackFalseyNull = {
+    expr = fallback null "fallback";
+    expected = "fallback";
+  };
+  testFallbackFalseyList = {
+    expr = fallback [] [ 1 2 3 ];
+    expected = [ 1 2 3 ];
+  };
+  testFallbackFalseyAttrs = {
+    expr = fallback {} { foo = "bar"; };
+    expected = { foo = "bar"; };
+  };
+  testFallbackFalseyBool = {
+    expr = fallback false true;
+    expected = true;
+  };
+  testFallbackFalseyString = {
+    expr = fallback "" "fallback";
+    expected = "fallback";
+  };
 }
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 832ef23642ab..6b186fffc7db 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1210,14 +1210,24 @@ in {
       lib.reverseList (go i);
 
   /**
-    Returns the first argument if it is truthy, otherwise the second argument.
-
-    Truthiness is determined by the following rules:
-    - Booleans: `true` is truthy, `false` is falsy.
-    - Lists: Any non-empty list is truthy, the empty list is falsy.
-    - Sets: Any non-empty set is truthy, the empty set is falsy.
-    - Strings: Any non-empty string is truthy, the empty string is falsy.
-    - null: is falsy.
+    Returns the first argument unless it is empty or null, in which case it returns the second argument.
+
+    The following values are determined to be empty:
+    `false`, `[]`, `{}`, `""`, `null`
+
+    # Inputs
+
+    `a`
+    : 1\. Function argument
+
+    `b`
+    : The argument to return if the first argument is empty or null.
+
+    # Type
+
+    ```
+    fallback :: a -> b -> a | b
+    ```
   */
   fallback = a: b:
     if a == [] || a == null || a == {} || a == "" || a == false
