From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] inherit the sut
Date: Wed, 27 Nov 2024 20:55:35 +0000
Message-ID: <359668.patch.ac6b384a9d9e@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/ac6b384a9d9e857bbe3e60bef29545ac29307aac
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/attrsets.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/lib/tests/attrsets.nix b/lib/tests/attrsets.nix
index 10695a8c6d26..e2ae741a6595 100644
--- a/lib/tests/attrsets.nix
+++ b/lib/tests/attrsets.nix
@@ -1,5 +1,10 @@
 let
   lib = import ../default.nix;
+
+  inherit (lib.attrsets)
+    pathOperationsToAttrPaths
+    pathOperationsToAttrPaths'
+    ;
 in
 
 lib.runTests {
@@ -7,7 +12,7 @@ lib.runTests {
   # pathOperationsToAttrPaths; the other functions need to be tested too.
 
   testPathOperationsToAttrPaths'Immediate = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" "from";
+    expr = pathOperationsToAttrPaths' [ ] "foo" "from";
     expected = [
       {
         name = "from";
@@ -16,7 +21,7 @@ lib.runTests {
     ];
   };
   testPathOperationsToAttrPaths'Nested1 = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
+    expr = pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
     expected = [
       {
         name = "from";
@@ -28,7 +33,7 @@ lib.runTests {
     ];
   };
   testPathOperationsToAttrPaths'Nested2 = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
+    expr = pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
     expected = [
       {
         name = "from";
@@ -41,7 +46,7 @@ lib.runTests {
     ];
   };
   testPathOperationsToAttrPaths'NestedInSame = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
+    expr = pathOperationsToAttrPaths' [ ] "foo" {
       bar = "from";
       baz = "to";
     };
@@ -63,7 +68,7 @@ lib.runTests {
     ];
   };
   testPathOperationsToAttrPaths'CommonPrefix = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
+    expr = pathOperationsToAttrPaths' [ ] "foo" {
       common.prefix.bar = "from";
       common.prefix.baz = "to";
     };
@@ -89,7 +94,7 @@ lib.runTests {
     ];
   };
   testPathOperationsToAttrPaths = {
-    expr = lib.attrsets.pathOperationsToAttrPaths {
+    expr = pathOperationsToAttrPaths {
       foo.bar = "from";
       baz.quux = "to";
     };
