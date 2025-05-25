From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib/attrsets: add tests for getFirstOutput
Date: Sun, 25 May 2025 12:27:24 +0000
Message-ID: <410779.patch.d9f168c77c4d@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779/commits/d9f168c77c4d50935b6f8f331ef454a10cb2eac1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0d8377ec6006..c319512d0813 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -61,6 +61,7 @@ let
     genList
     getExe
     getExe'
+    getFirstOutput
     getLicenseFromSpdxIdOr
     groupBy
     groupBy'
@@ -144,6 +145,16 @@ let
       inherit expected;
     };
 
+  basicTestDerivation = lib.extendDerivation true { } (derivation {
+    name = "test";
+    builder = "builder";
+    system = "system";
+    outputs = [
+      "first"
+      "second"
+    ];
+  });
+
 in
 
 runTests {
@@ -2020,6 +2031,31 @@ runTests {
     };
   };
 
+  testGetFirstOutputFirst = {
+    expr = getFirstOutput [ "out" "first" ] basicTestDerivation;
+    expected = basicTestDerivation.first;
+  };
+
+  testGetFirstOutputSecond = {
+    expr = getFirstOutput [ "out" "second" ] basicTestDerivation;
+    expected = basicTestDerivation.second;
+  };
+
+  testGetFirstOutputEmpty = {
+    expr = getFirstOutput [ ] basicTestDerivation;
+    expected = basicTestDerivation;
+  };
+
+  testGetFirstOutputNonExisting = {
+    expr = getFirstOutput [ "out" "third" ] basicTestDerivation;
+    expected = basicTestDerivation;
+  };
+
+  testGetFirstOutputWithOutputSpecified = {
+    expr = getFirstOutput [ "out" "first" ] basicTestDerivation.second;
+    expected = basicTestDerivation.second;
+  };
+
   testMergeAttrsListExample1 = {
     expr = attrsets.mergeAttrsList [
       {
