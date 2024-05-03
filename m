From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] Revert "hotdoc: 0.15 -> 0.16"
Date: Fri, 03 May 2024 15:18:28 +0000
Message-ID: <308825.patch.57f6ac659071@nixpkgs.nixlore.dev>
In-Reply-To: <308825@nixpkgs.nixlore.dev>
References: <308825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308825/commits/57f6ac659071681bf56db8b95e233ab893dd2311
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7cf0402c9f680c0f5db65c50dc1326dd108b9826.
It breaks the build for me (on x86_64-linux and aarch64-darwin),
and I fail to see why the update is even needed, so let's not do it now.
/cc PR #306016
---
 pkgs/development/tools/hotdoc/default.nix | 25 +++++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
index fbb4b2017ff4..4f58f961b9f8 100644
--- a/pkgs/development/tools/hotdoc/default.nix
+++ b/pkgs/development/tools/hotdoc/default.nix
@@ -1,9 +1,9 @@
 { lib
 , stdenv
 , buildPythonApplication
+, fetchpatch
 , fetchPypi
 , pytestCheckHook
-, python
 , pkg-config
 , cmake
 , flex
@@ -28,14 +28,22 @@
 
 buildPythonApplication rec {
   pname = "hotdoc";
-  version = "0.16";
+  version = "0.15";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rxhW1U+d0j4FOKfcRCO2nSndf1Sk/m40hEYGq1Gj6rM=";
+    hash = "sha256-sfQ/iBd1Z+YqnaOg8j32rC2iucdiiK3Tff9NfYFnQyc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-test-hotdoc.patch";
+      url = "https://github.com/hotdoc/hotdoc/commit/d2415a520e960a7b540742a0695b699be9189540.patch";
+      hash = "sha256-9ORZ91c+/oRqEp2EKXjKkz7u8mLnWCq3uPsc3G4NB9E=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -78,7 +86,7 @@ buildPythonApplication rec {
   ];
 
   # Run the tests by package instead of current dir
-  pytestFlagsArray = [ "${builtins.placeholder "out"}/${python.sitePackages}" "--pyargs" "hotdoc" ];
+  pytestFlagsArray = [ "--pyargs" "hotdoc" ];
 
   disabledTests = [
     # Test does not correctly handle path normalization for test comparison
@@ -91,11 +99,10 @@ buildPythonApplication rec {
   # Hardcode libclang paths
   postPatch = ''
     substituteInPlace hotdoc/extensions/c/c_extension.py \
-      --replace-fail "shutil.which('llvm-config')" 'True' \
-      --replace-fail "$(echo -e "subprocess.check_output(\n            ['clang', '--print-resource-dir']).strip().decode()")" '""' \
-      --replace-fail "$(echo -e "subprocess.check_output(\n        ['llvm-config', '--version']).strip().decode()")" '"${lib.versions.major llvmPackages.libclang.version}"' \
-      --replace-fail "$(echo -e "subprocess.check_output(\n        ['llvm-config', '--prefix']).strip().decode()")" '"${llvmPackages.libclang.lib}"' \
-      --replace-fail "subprocess.check_output(['llvm-config', '--libdir']).strip().decode()" '"${llvmPackages.libclang.lib}/lib"'
+      --replace "shutil.which('llvm-config')" 'True' \
+      --replace "subprocess.check_output(['llvm-config', '--version']).strip().decode()" '"${lib.versions.major llvmPackages.libclang.version}"' \
+      --replace "subprocess.check_output(['llvm-config', '--prefix']).strip().decode()" '"${llvmPackages.libclang.lib}"' \
+      --replace "subprocess.check_output(['llvm-config', '--libdir']).strip().decode()" '"${llvmPackages.libclang.lib}/lib"'
   '';
 
   # Make pytest run from a temp dir to have it pick up installed package for cmark
