From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Middle work for getting gcc to offload to amd
Date: Fri, 20 Dec 2024 19:11:28 +0000
Message-ID: <366903.patch.b8bc6fcd24d0@nixpkgs.nixlore.dev>
In-Reply-To: <366903@nixpkgs.nixlore.dev>
References: <366903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366903/commits/b8bc6fcd24d04410458b837cfb27d519f4153682
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/gcc/common/configure-flags.nix | 7 ++++++-
 pkgs/development/compilers/gcc/default.nix               | 9 ++++++++-
 pkgs/development/misc/newlib/default.nix                 | 4 ++--
 pkgs/top-level/all-packages.nix                          | 9 +++++++++
 4 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 25d4f1f53bae..76a96325e201 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -9,6 +9,8 @@
 
 , enableLTO
 , enableMultilib
+, enableOffload
+, offloadTarget
 , enablePlugin
 , disableGdbPlugin ? !enablePlugin
 , enableShared
@@ -161,6 +163,7 @@ let
       "--without-included-gettext"
       "--with-system-zlib"
       "--enable-static"
+      (lib.optionals enableOffload [ "--enable-offload-targets=amdgcn-amdhsa" ] )
       "--enable-languages=${
         lib.concatStringsSep ","
           (  lib.optional langC        "c"
@@ -208,7 +211,9 @@ let
     ++ import ../common/platform-flags.nix { inherit (stdenv)  targetPlatform; inherit lib; }
     ++ lib.optionals (targetPlatform != hostPlatform) crossConfigureFlags
     ++ lib.optional disableBootstrap' "--disable-bootstrap"
-
+    ++ lib.optionals (offloadTarget == "amdgcn-amdhsa") [
+      "--target=amdgcn-amdhsa" "--enable-as-accelerator-for=x86_64-pc-linux-gnu"
+    ]
     # Platform-specific flags
     ++ lib.optional (targetPlatform == hostPlatform && targetPlatform.isx86_32) "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
     ++ lib.optional targetPlatform.isNetBSD "--disable-libssp" # Provided by libc.
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 5e35a660785c..51a01715a466 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -13,9 +13,11 @@
 , staticCompiler ? false
 , enableShared ? stdenv.targetPlatform.hasSharedLibraries
 , enableLTO ? stdenv.hostPlatform.hasSharedLibraries
+, enableOffload ? false
+, offloadTarget ? ""
 , texinfo ? null
 , perl ? null # optional, for texi2pod (then pod2man)
-, gmp, mpfr, libmpc, gettext, which, patchelf, binutils
+, gmp, mpfr, libmpc, gettext, which, patchelf, binutils, newlib
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
 , libucontext ? null
@@ -111,6 +113,8 @@ let
         disableBootstrap
         disableGdbPlugin
         enableLTO
+        enableOffload
+        offloadTarget
         enableMultilib
         enablePlugin
         enableShared
@@ -152,6 +156,7 @@ let
         threadsCross
         which
         zlib
+        newlib
       ;
     };
 
@@ -356,6 +361,8 @@ pipe ((callFile ./common/builder.nix {}) ({
   '';
 } // optionalAttrs enableMultilib {
   dontMoveLib64 = true;
+} // optionalAttrs (offloadTarget == "amdgcn-amdhsa") {
+  newlibSrc = newlib.src;
 }
 ))
 ([
diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index ee34f56ebb5c..e891cf39dc3a 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newlib";
-  version = "4.3.0.20230120";
+  version = "4.4.0.20231231";
 
   src = fetchurl {
     url = "ftp://sourceware.org/pub/newlib/newlib-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-g6Yqma9Z4465sMWO0JLuJNcA//Q6IsA+QzlVET7zUVA=";
+    sha256 = "sha256-DBZqOeG/CVHfr81olJ/g5LbTZYCB1igvOa7vxjEPLxM=";
   };
 
   patches = lib.optionals nanoizeNewlib [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 136e2e6d2dcb..9347840703e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6118,6 +6118,15 @@ with pkgs;
 
   gcc_latest = gcc14;
 
+  gcc_offload = wrapCC (gcc.cc.override {
+    enableOffload = true;
+  });
+
+  gcc_amd = wrapCC (gcc.cc.override {
+    offloadTarget = "amdgcn-amdhsa";
+    withoutTargetLibc = true;
+  });
+
   libgccjit = gcc.cc.override {
     name = "libgccjit";
     langFortran = false;
