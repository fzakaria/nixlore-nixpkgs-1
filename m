From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] circt: format files
Date: Sat, 12 Oct 2024 00:19:35 +0000
Message-ID: <348019.patch.28bd698b9489@nixpkgs.nixlore.dev>
In-Reply-To: <348019@nixpkgs.nixlore.dev>
References: <348019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348019/commits/28bd698b948953029100cd7bf33df44fb71dbe7b
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/circt-llvm.nix | 30 ++++++++++++-------
 pkgs/by-name/ci/circt/package.nix    | 45 ++++++++++++++++++----------
 2 files changed, 50 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ci/circt/circt-llvm.nix b/pkgs/by-name/ci/circt/circt-llvm.nix
index 8375ccc22f8f..f5f7a685e2f4 100644
--- a/pkgs/by-name/ci/circt/circt-llvm.nix
+++ b/pkgs/by-name/ci/circt/circt-llvm.nix
@@ -1,17 +1,23 @@
-{ lib
-, stdenv
-, cmake
-, ninja
-, circt
-, llvm
-, python3
-}: stdenv.mkDerivation {
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  circt,
+  llvm,
+  python3,
+}:
+stdenv.mkDerivation {
   pname = circt.pname + "-llvm";
   inherit (circt) version src;
 
   requiredSystemFeatures = [ "big-parallel" ];
 
-  nativeBuildInputs = [ cmake ninja python3 ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+  ];
 
   preConfigure = ''
     cd llvm/llvm
@@ -30,7 +36,11 @@
     "-DLLVM_INSTALL_UTILS=ON"
   ];
 
-  outputs = [ "out" "lib" "dev" ];
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
 
   # Get rid of ${extra_libdir} (which ends up containing a path to circt-llvm.dev
   # in circt) so that we only have to remove the one fixed rpath.
diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index c3f16b447e2f..7a3f6f989962 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -1,15 +1,16 @@
-{ stdenv
-, lib
-, cmake
-, coreutils
-, python3
-, git
-, fetchFromGitHub
-, ninja
-, lit
-, z3
-, gitUpdater
-, callPackage
+{
+  stdenv,
+  lib,
+  cmake,
+  coreutils,
+  python3,
+  git,
+  fetchFromGitHub,
+  ninja,
+  lit,
+  z3,
+  gitUpdater,
+  callPackage,
 }:
 
 let
@@ -29,7 +30,13 @@ stdenv.mkDerivation rec {
 
   requiredSystemFeatures = [ "big-parallel" ];
 
-  nativeBuildInputs = [ cmake ninja git pythonEnv z3 ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+    git
+    pythonEnv
+    z3
+  ];
   buildInputs = [ circt-llvm ];
 
   cmakeFlags = [
@@ -65,7 +72,11 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkTarget = "check-circt check-circt-integration";
 
-  outputs = [ "out" "lib" "dev" ];
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
 
   # Copy circt-llvm's postFixup stage so that it can make all our dylib references
   # absolute as well.
@@ -89,7 +100,11 @@ stdenv.mkDerivation rec {
     description = "Circuit IR compilers and tools";
     homepage = "https://circt.org/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sharzy pineapplehunter sequencer ];
+    maintainers = with lib.maintainers; [
+      sharzy
+      pineapplehunter
+      sequencer
+    ];
     platforms = lib.platforms.all;
   };
 }
