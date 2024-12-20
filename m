From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] More gcc
Date: Fri, 20 Dec 2024 19:11:29 +0000
Message-ID: <366903.patch.98338f45a403@nixpkgs.nixlore.dev>
In-Reply-To: <366903@nixpkgs.nixlore.dev>
References: <366903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366903/commits/98338f45a40360b30c07fe529d2ee69e4288817c
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                             |  5 +++++
 lib/systems/parse.nix                                |  3 +++
 .../compilers/gcc/common/configure-flags.nix         | 12 +++++-------
 .../compilers/gcc/common/dependencies.nix            |  6 ++++--
 pkgs/development/compilers/gcc/default.nix           |  4 +---
 .../development/compilers/llvm/common/common-let.nix |  1 +
 pkgs/top-level/all-packages.nix                      |  5 +----
 7 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 223de50f67dd..f45e3166cb71 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -167,6 +167,11 @@ rec {
     config = "avr";
   };
 
+  amdgcn = {
+    config = "amdgcn-amdhsa";
+    libc = "newlib";
+  };
+
   vc4 = {
     config = "vc4-elf";
     libc = "newlib";
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index fa3cc02647ae..ff7ffa1449e6 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -163,6 +163,8 @@ rec {
     msp430   = { bits = 16; significantByte = littleEndian; family = "msp430"; };
     avr      = { bits = 8; family = "avr"; };
 
+    amdgcn   = { bits = 64; significantByte = littleEndian; family = "amdgcn"; };
+
     vc4      = { bits = 32; significantByte = littleEndian; family = "vc4"; };
 
     or1k     = { bits = 32; significantByte = bigEndian; family = "or1k"; };
@@ -338,6 +340,7 @@ rec {
     ghcjs    = { execFormat = unknown; families = { }; };
     genode   = { execFormat = elf;     families = { }; };
     mmixware = { execFormat = unknown; families = { }; };
+    amdhsa   = { execFormat = unknown; families = { }; };
   } // { # aliases
     # 'darwin' is the kernel for all of them. We choose macOS by default.
     darwin = kernels.macos;
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 76a96325e201..f686d2880a51 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -10,7 +10,6 @@
 , enableLTO
 , enableMultilib
 , enableOffload
-, offloadTarget
 , enablePlugin
 , disableGdbPlugin ? !enablePlugin
 , enableShared
@@ -55,10 +54,10 @@ let
 
   crossConfigureFlags =
     # Ensure that -print-prog-name is able to find the correct programs.
-    [
+    (lib.optionals (targetPlatform.config != "amdgcn-amdhsa") [
       "--with-as=${if targetPackages.stdenv.cc.bintools.isLLVM then binutils else targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-as"
       "--with-ld=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-ld"
-    ]
+    ])
     ++ (if withoutTargetLibc then [
       "--disable-libssp"
       "--disable-nls"
@@ -163,7 +162,6 @@ let
       "--without-included-gettext"
       "--with-system-zlib"
       "--enable-static"
-      (lib.optionals enableOffload [ "--enable-offload-targets=amdgcn-amdhsa" ] )
       "--enable-languages=${
         lib.concatStringsSep ","
           (  lib.optional langC        "c"
@@ -180,7 +178,7 @@ let
           )
       }"
     ]
-
+    ++ lib.optional enableOffload "--enable-offload-targets=amdgcn-amdhsa"
     ++ (if (enableMultilib || targetPlatform.isAvr)
       then ["--enable-multilib" "--disable-libquadmath"]
       else ["--disable-multilib"])
@@ -211,8 +209,8 @@ let
     ++ import ../common/platform-flags.nix { inherit (stdenv)  targetPlatform; inherit lib; }
     ++ lib.optionals (targetPlatform != hostPlatform) crossConfigureFlags
     ++ lib.optional disableBootstrap' "--disable-bootstrap"
-    ++ lib.optionals (offloadTarget == "amdgcn-amdhsa") [
-      "--target=amdgcn-amdhsa" "--enable-as-accelerator-for=x86_64-pc-linux-gnu"
+    ++ lib.optionals (targetPlatform.config == "amdgcn-amdhsa") [
+      "--target=amdgcn--amdhsa" "--enable-as-accelerator-for=x86_64-pc-linux-gnu"
     ]
     # Platform-specific flags
     ++ lib.optional (targetPlatform == hostPlatform && targetPlatform.isx86_32) "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index 0e29fd51e45b..d3726cc43cca 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -55,7 +55,9 @@ in
   # same for all gcc's
   depsBuildTarget =
     (
-      if hostPlatform == buildPlatform then
+      if (targetPlatform.config == "amdgcn-amdhsa") then
+        [ ]
+      else if hostPlatform == buildPlatform then
         [
           targetPackages.stdenv.cc.bintools # newly-built gcc will be used
         ]
@@ -75,7 +77,7 @@ in
       libmpc
     ]
     ++ optionals (lib.versionAtLeast version "10") [ libxcrypt ]
-    ++ [
+    ++ optionals (targetPlatform.config != "amdgcn-amdhsa") [
       targetPackages.stdenv.cc.bintools # For linking code at run-time
     ]
     ++ optionals (isl != null) [ isl ]
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 51a01715a466..de0b32effa53 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -14,7 +14,6 @@
 , enableShared ? stdenv.targetPlatform.hasSharedLibraries
 , enableLTO ? stdenv.hostPlatform.hasSharedLibraries
 , enableOffload ? false
-, offloadTarget ? ""
 , texinfo ? null
 , perl ? null # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf, binutils, newlib
@@ -114,7 +113,6 @@ let
         disableGdbPlugin
         enableLTO
         enableOffload
-        offloadTarget
         enableMultilib
         enablePlugin
         enableShared
@@ -361,7 +359,7 @@ pipe ((callFile ./common/builder.nix {}) ({
   '';
 } // optionalAttrs enableMultilib {
   dontMoveLib64 = true;
-} // optionalAttrs (offloadTarget == "amdgcn-amdhsa") {
+} // optionalAttrs (targetPlatform.config == "amdgcn-amdhsa") {
   newlibSrc = newlib.src;
 }
 ))
diff --git a/pkgs/development/compilers/llvm/common/common-let.nix b/pkgs/development/compilers/llvm/common/common-let.nix
index a33d8db3ad48..21c7a00c5ed3 100644
--- a/pkgs/development/compilers/llvm/common/common-let.nix
+++ b/pkgs/development/compilers/llvm/common/common-let.nix
@@ -17,6 +17,7 @@ rec {
 
     # See llvm/cmake/config-ix.cmake.
     platforms =
+      ["amdgcn-amdhsa" ]++
       lib.platforms.aarch64 ++
       lib.platforms.arm ++
       lib.platforms.mips ++
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9347840703e0..7e1f0d59e485 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6122,10 +6122,7 @@ with pkgs;
     enableOffload = true;
   });
 
-  gcc_amd = wrapCC (gcc.cc.override {
-    offloadTarget = "amdgcn-amdhsa";
-    withoutTargetLibc = true;
-  });
+  amdgcc = pkgsCross.amdgcn.buildPackages.gcc;
 
   libgccjit = gcc.cc.override {
     name = "libgccjit";
