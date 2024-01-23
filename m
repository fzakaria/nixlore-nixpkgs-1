From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] targetPackages_bintools: give it a top-level entry
Date: Tue, 23 Jan 2024 19:48:52 +0000
Message-ID: <283295.patch.80e8227e18b9@nixpkgs.nixlore.dev>
In-Reply-To: <283295@nixpkgs.nixlore.dev>
References: <283295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283295/commits/80e8227e18b95f0a78e1bb4040ef293e24ebed03
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to avoid setting off the unspliced-dependency check, we
need to make sure that the targetPackages.stdenv.cc.bintools used by
gcc gets spliced.  In order for it to be spliced, it needs a
top-level entry in all-packages.nix.  Therefore, this commit adds one.

This also causes us to stop abusing targetPackages to access the
linker, which is a good thing.
---
 .../compilers/gcc/common/configure-flags.nix          |  6 +++---
 .../development/compilers/gcc/common/dependencies.nix |  6 +++---
 pkgs/development/compilers/gcc/default.nix            |  5 +++--
 pkgs/top-level/all-packages.nix                       | 11 +++++++++--
 4 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 05fd9406377d..b7a4f7990373 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, targetPackages
+, targetPackages_bintools
 
 , withoutTargetLibc, libcCross
 , threadsCross
@@ -56,8 +56,8 @@ let
   crossConfigureFlags =
     # Ensure that -print-prog-name is able to find the correct programs.
     [
-      "--with-as=${if targetPackages.stdenv.cc.bintools.isLLVM then binutils else targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-as"
-      "--with-ld=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-ld"
+      "--with-as=${if targetPackages_bintools.isLLVM then binutils else targetPackages_bintools}/bin/${targetPlatform.config}-as"
+      "--with-ld=${targetPackages_bintools}/bin/${targetPlatform.config}-ld"
     ]
     ++ (if withoutTargetLibc then [
       "--disable-libssp"
diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index a38cdcb9e20f..99a50305fe4a 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -2,7 +2,6 @@
 , stdenv
 , version
 , buildPackages
-, targetPackages
 , texinfo
 , which
 , gettext
@@ -12,6 +11,7 @@
 , gmp
 , mpfr
 , libmpc
+, targetPackages_bintools
 , libucontext ? null
 , libxcrypt ? null
 , cloog ? null
@@ -62,7 +62,7 @@ in
   depsBuildTarget =
     (
       if hostPlatform == buildPlatform then [
-        targetPackages.stdenv.cc.bintools # newly-built gcc will be used
+        targetPackages_bintools # newly-built gcc will be used
       ] else assert targetPlatform == hostPlatform; [
         # build != host == target
         stdenv.cc
@@ -77,7 +77,7 @@ in
   ]
   ++ optionals (lib.versionAtLeast version "10") [ libxcrypt ]
   ++ [
-    targetPackages.stdenv.cc.bintools # For linking code at run-time
+    targetPackages_bintools # For linking code at run-time
   ]
   ++ optionals (lib.versionOlder version "5" && cloog != null) [ cloog ]
   ++ optionals (isl != null) [ isl ]
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index e0ca04a13878..f7acbdca5a47 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
+{ lib, stdenv, fetchurl, fetchpatch, noSysDirs
 , langC ? true, langCC ? true, langFortran ? false
 , langAda ? false
 , langObjC ? stdenv.targetPlatform.isDarwin
@@ -14,6 +14,7 @@
 , texinfo ? null
 , perl ? null # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf, binutils
+, targetPackages_bintools
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
 , libucontext ? null
@@ -173,7 +174,7 @@ let inherit version;
         reproducibleBuild
         staticCompiler
         stdenv
-        targetPackages
+        targetPackages_bintools
         texinfo
         threadsCross
         which
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3694f66f716..1c4e7dcb3cd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15926,6 +15926,10 @@ with pkgs;
     then overrideCC stdenv buildPackages.llvmPackages.clangNoLibc
     else gccCrossLibcStdenv;
 
+  # This needs to have a top-level entry here in all-packages.nix in
+  # order to be spliced.
+  targetPackages_bintools = targetPackages.stdenv.cc.bintools;
+
   # The GCC used to build libc for the target platform. Normal gccs will be
   # built with, and use, that cross-compiled libc.
   gccWithoutTargetLibc = assert stdenv.targetPlatform != stdenv.hostPlatform; let
@@ -15944,7 +15948,7 @@ with pkgs;
         withoutTargetLibc = true;
         langCC = false;
         libcCross = libcCross1;
-        targetPackages.stdenv.cc.bintools = binutilsNoLibc;
+        targetPackages_bintools = __splicedPackages.binutilsNoLibc;
         enableShared =
           stdenv.targetPlatform.hasSharedLibraries
 
@@ -18590,7 +18594,10 @@ with pkgs;
       enableGold = false;
     };
   });
-  binutilsNoLibc = wrapBintoolsWith {
+  binutilsNoLibc =
+    # this `if..then null else` is an ugly hack to prevent infinite recursion
+    if stdenv.hostPlatform == stdenv.targetPlatform then null else
+    wrapBintoolsWith {
     bintools = binutils-unwrapped;
     libc = preLibcCrossHeaders;
   };
