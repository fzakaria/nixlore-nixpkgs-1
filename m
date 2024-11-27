From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] more tests and better names
Date: Wed, 27 Nov 2024 20:55:32 +0000
Message-ID: <359668.patch.b1b1edd11bae@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/b1b1edd11baefe8def63f26b28e39cc8786e849e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/rename-spect.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/lib/tests/rename-spect.nix b/lib/tests/rename-spect.nix
index 837fc501f484..6825f520fd98 100644
--- a/lib/tests/rename-spect.nix
+++ b/lib/tests/rename-spect.nix
@@ -3,7 +3,7 @@ let
 in
 
 lib.runTests {
-  testProcessAttrImmediate = {
+  testPathOperationsToAttrPaths'_Immediate = {
     expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" "from";
     expected = [
       {
@@ -12,7 +12,7 @@ lib.runTests {
       }
     ];
   };
-  testProcessAttrNested1 = {
+  testPathOperationsToAttrPaths'_Nested1 = {
     expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
     expected = [
       {
@@ -24,7 +24,20 @@ lib.runTests {
       }
     ];
   };
-  testProcessAttrNestedInSame = {
+  testPathOperationsToAttrPaths'_Nested2 = {
+    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "bar"
+          "baz"
+        ];
+      }
+    ];
+  };
+  testPathOperationsToAttrPaths'_NestedInSame = {
     expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" {
       bar = "from";
       baz = "to";
@@ -46,7 +59,7 @@ lib.runTests {
       }
     ];
   };
-  testProcessAttrNestedInSameDeeper = {
+  testPathOperationsToAttrPaths'_commonPrefix = {
     expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" {
       common.prefix.bar = "from";
       common.prefix.baz = "to";
@@ -72,7 +85,7 @@ lib.runTests {
       }
     ];
   };
-  testRenameSpec = {
+  testPathOperationsToAttrPaths = {
     expr = lib.modules.pathOperationsToAttrPaths {
       foo.bar = "from";
       baz.quux = "to";
