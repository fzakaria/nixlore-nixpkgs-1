From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] clasp: use callPackage syntax instead of `with` to pass needed packages
Date: Sat, 02 Dec 2023 01:52:24 +0000
Message-ID: <271568.patch.b4f5dd512b59@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/b4f5dd512b599c0ce664b842ba2d5bf555787f96
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/clasp/default.nix | 44 ++++++++++++++------
 pkgs/top-level/all-packages.nix              |  5 ++-
 2 files changed, 35 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index be3ffaedd1d7..60d2027e6ed5 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -1,8 +1,21 @@
-{ pkgs, lib, fetchFromGitHub, llvmPackages_15 }:
-
+{ stdenv
+, lib
+, fetchFromGitHub
+, boost
+, cacert
+, fmt_9
+, git
+, gmpxx
+, libclang
+, libelf
+, libunwind
+, llvm
+, ninja
+, pkg-config
+, sbcl
+}:
 
 let
-
   src = fetchFromGitHub {
     owner = "clasp-developers";
     repo = "clasp";
@@ -19,16 +32,19 @@ let
     "src/libatomic_ops"
   ];
 
-  reposTarball = llvmPackages_15.stdenv.mkDerivation {
+  reposTarball = stdenv.mkDerivation {
     pname = "clasp-repos";
     version = "tarball";
     inherit src;
+
     patches = [ ./clasp-pin-repos-commits.patch ];
-    nativeBuildInputs = with pkgs; [
+
+    nativeBuildInputs = [
       sbcl
       git
       cacert
     ];
+
     buildPhase = ''
       export SOURCE_DATE_EPOCH=1
       export ASDF_OUTPUT_TRANSLATIONS=$(pwd):$(pwd)/__fasls
@@ -37,22 +53,24 @@ let
         find $x -type d -name .git -exec rm -rvf {} \; || true
       done
     '';
+
     installPhase = ''
       tar --owner=0 --group=0 --numeric-owner --format=gnu \
         --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
         -czf $out ${lib.concatStringsSep " " reposDirs}
     '';
+
     outputHashMode = "flat";
     outputHashAlgo = "sha256";
     outputHash = "sha256-vgwThjn2h3nKnShtKoHgaPdH/FDHv28fLMQvKFEwG6o=";
   };
-
 in
-llvmPackages_15.stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "clasp";
   version = "2.2.0";
   inherit src;
-  nativeBuildInputs = (with pkgs; [
+
+  nativeBuildInputs = [
     sbcl
     git
     pkg-config
@@ -62,10 +80,10 @@ llvmPackages_15.stdenv.mkDerivation {
     boost
     libunwind
     ninja
-  ]) ++ (with llvmPackages_15; [
     llvm
     libclang
-  ]);
+  ];
+
   configurePhase = ''
     export SOURCE_DATE_EPOCH=1
     export ASDF_OUTPUT_TRANSLATIONS=$(pwd):$(pwd)/__fasls
@@ -80,9 +98,11 @@ llvmPackages_15.stdenv.mkDerivation {
       --lib-path=$out/lib \
       --share-path=$out/share
   '';
+
   buildPhase = ''
     ninja -C build
   '';
+
   installPhase = ''
     ninja -C build install
   '';
@@ -94,9 +114,7 @@ llvmPackages_15.stdenv.mkDerivation {
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     # Upstream claims support, but breaks with:
     # error: use of undeclared identifier 'aligned_alloc'
-    broken = llvmPackages_15.stdenv.isDarwin;
+    broken = stdenv.isDarwin;
     homepage = "https://github.com/clasp-developers/clasp";
   };
-
 }
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3aea3b9605ae..63f94f66a36e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25998,7 +25998,10 @@ with pkgs;
 
   # Clasp Common Lisp
   clasp-common-lisp = wrapLisp {
-    pkg = callPackage ../development/compilers/clasp { };
+    pkg = callPackage ../development/compilers/clasp {
+      stdenv = clang15Stdenv;
+      inherit (llvmPackages_15) llvm libclang;
+    };
     faslExt = "fasp";
   };
 
