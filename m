From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.openmp: move patches out of common
Date: Wed, 05 Mar 2025 05:24:24 +0000
Message-ID: <387181.patch.fc1f1093993d@nixpkgs.nixlore.dev>
In-Reply-To: <387181@nixpkgs.nixlore.dev>
References: <387181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387181/commits/fc1f1093993d46addf7c31dc9cea376ba380a53d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         | 19 --------------
 .../compilers/llvm/common/openmp/default.nix  | 25 +++++++++++++++++--
 2 files changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 06a38b45064e..92d3219cfc90 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -1198,25 +1198,6 @@ let
         };
 
         openmp = callPackage ./openmp {
-          patches =
-            lib.optional (
-              lib.versionAtLeast metadata.release_version "15" && lib.versionOlder metadata.release_version "19"
-            ) (metadata.getVersionFile "openmp/fix-find-tool.patch")
-            ++ lib.optional (
-              lib.versionAtLeast metadata.release_version "14" && lib.versionOlder metadata.release_version "18"
-            ) (metadata.getVersionFile "openmp/gnu-install-dirs.patch")
-            ++ lib.optional (lib.versionAtLeast metadata.release_version "14") (
-              metadata.getVersionFile "openmp/run-lit-directly.patch"
-            )
-            ++
-              lib.optional (lib.versionOlder metadata.release_version "14")
-                # Fix cross.
-                (
-                  fetchpatch {
-                    url = "https://github.com/llvm/llvm-project/commit/5e2358c781b85a18d1463fd924d2741d4ae5e42e.patch";
-                    hash = "sha256-UxIlAifXnexF/MaraPW0Ut6q+sf3e7y1fMdEv1q103A=";
-                  }
-                );
         };
       }
       // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "20") {
diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index d1fc8f74b9d3..2e04551a3f7b 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , llvm_meta
 , release_version
-, patches ? []
 , monorepoSrc ? null
 , src ? null
 , runCommand
@@ -19,6 +18,8 @@
 , devExtraCmakeFlags ? []
 , ompdSupport ? true
 , ompdGdbSupport ? ompdSupport
+, getVersionFile
+, fetchpatch
 }:
 
 assert lib.assertMsg (ompdGdbSupport -> ompdSupport) "OMPD GDB support requires OMPD support!";
@@ -36,7 +37,7 @@ let
       '') else src;
 in
 stdenv.mkDerivation (rec {
-  inherit pname version patches;
+  inherit pname version;
 
   src = src';
 
@@ -49,6 +50,26 @@ stdenv.mkDerivation (rec {
     if lib.versionOlder release_version "14" then [ "-p2" ]
     else null;
 
+  patches =
+    lib.optional (
+      lib.versionAtLeast release_version "15" && lib.versionOlder release_version "19"
+    ) (getVersionFile "openmp/fix-find-tool.patch")
+    ++ lib.optional (
+      lib.versionAtLeast release_version "14" && lib.versionOlder release_version "18"
+    ) (getVersionFile "openmp/gnu-install-dirs.patch")
+    ++ lib.optional (lib.versionAtLeast release_version "14") (
+      getVersionFile "openmp/run-lit-directly.patch"
+    )
+    ++
+      lib.optional (lib.versionOlder release_version "14")
+        # Fix cross.
+        (
+          fetchpatch {
+            url = "https://github.com/llvm/llvm-project/commit/5e2358c781b85a18d1463fd924d2741d4ae5e42e.patch";
+            hash = "sha256-UxIlAifXnexF/MaraPW0Ut6q+sf3e7y1fMdEv1q103A=";
+          }
+       );
+
   nativeBuildInputs = [
     cmake
     python3.pythonOnBuildForHost
