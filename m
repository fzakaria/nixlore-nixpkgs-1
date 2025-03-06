From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: Fix native linux build targeted for FreeBSD
Date: Thu, 06 Mar 2025 09:18:19 +0000
Message-ID: <387543.patch.a0f85cf0ba33@nixpkgs.nixlore.dev>
In-Reply-To: <387543@nixpkgs.nixlore.dev>
References: <387543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387543/commits/a0f85cf0ba332ab4d1887aae223c601d297b00e8
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building gcc demands that the freebsd target triple include the libc
(i.e. kernel) version number.
---
 .../compilers/gcc/common/builder.nix          | 19 +++++++++++++++++++
 .../compilers/gcc/common/configure-flags.nix  |  4 +++-
 .../gcc/common/extra-target-flags.nix         |  4 +++-
 .../compilers/gcc/common/libgcc.nix           |  3 ++-
 pkgs/development/compilers/gcc/default.nix    | 13 ++++++++++---
 5 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 31ee6215eb85..f8d50957ebd4 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -3,6 +3,8 @@
   stdenv,
   enableMultilib,
   targetConfig,
+  targetConfig',
+  targetPackages,
 }:
 
 let
@@ -204,6 +206,13 @@ originalAttrs:
         mkdir ../build
         cd ../build
         configureScript=../$sourceRoot/configure
+      ''
+      + lib.optionalString stdenv.targetPlatform.isFreeBSD ''
+        mkdir -p "$TMP/bin"
+        export PATH="$PATH:$TMP/bin"
+        ln -s "$(which ${targetPackages.stdenv.cc.bintools.targetPrefix}ar)" "$TMP/bin/${targetConfig'}-ar"
+        ln -s "$(which ${targetPackages.stdenv.cc.bintools.targetPrefix}ranlib)" "$TMP/bin/${targetConfig'}-ranlib"
+        ln -s "$(which ${targetPackages.stdenv.cc.bintools.targetPrefix}nm)" "$TMP/bin/${targetConfig'}-nm"
       '';
 
     postConfigure = ''
@@ -362,4 +371,14 @@ originalAttrs:
         fi
       '';
   }
+  //
+    lib.optionalAttrs
+      (stdenv.targetPlatform.isFreeBSD || stdenv.hostPlatform.isFreeBSD || stdenv.buildPlatform.isFreeBSD)
+      {
+        # the version number must be passed or gcc gets very mad. Flags are in configure-flags.nix
+        configurePlatforms = [
+          "build"
+          "host"
+        ] ++ lib.optional (!stdenv.targetPlatform.isFreeBSD) "target";
+      }
 ))
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 3b09398dc678..7eb4e41febba 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   targetPackages,
+  targetConfig',
 
   withoutTargetLibc,
   libcCross,
@@ -302,7 +303,8 @@ let
       # Workaround build failures like:
       #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
       "--disable-werror"
-    ];
+    ]
+    ++ lib.optional stdenv.targetPlatform.isFreeBSD "--target=${targetConfig'}";
 
 in
 configureFlags
diff --git a/pkgs/development/compilers/gcc/common/extra-target-flags.nix b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
index 7acb440b434a..e344ce76d512 100644
--- a/pkgs/development/compilers/gcc/common/extra-target-flags.nix
+++ b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
@@ -5,6 +5,7 @@
   langD ? false,
   libcCross,
   threadsCross,
+  pkgsTargetTarget,
 }:
 
 let
@@ -29,7 +30,8 @@ in
         );
     in
     mkFlags libcCross langD
-    ++ lib.optionals (!withoutTargetLibc) (mkFlags (threadsCross.package or null) langD);
+    ++ lib.optionals (!withoutTargetLibc) (mkFlags (threadsCross.package or null) langD)
+    ++ lib.optionals targetPlatform.isFreeBSD (mkFlags pkgsTargetTarget.freebsd.libncurses-tinfo langD);
 
   EXTRA_LDFLAGS_FOR_TARGET =
     let
diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index 1d921a0bca8d..1c78a32e7e79 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -7,6 +7,7 @@
   langJit,
   enableShared,
   targetPlatform,
+  targetConfig,
   hostPlatform,
   withoutTargetLibc,
   libcCross,
@@ -51,7 +52,7 @@ lib.pipe drv
         (
           let
             targetPlatformSlash =
-              if lib.systems.equals hostPlatform targetPlatform then "" else "${targetPlatform.config}/";
+              if lib.systems.equals hostPlatform targetPlatform then "" else "${targetConfig}/";
 
             # If we are building a cross-compiler and the target libc provided
             # to us at build time has a libgcc, use that instead of building a
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 38f17692cefa..156f4c63079c 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -44,6 +44,7 @@
   gnused ? null,
   buildPackages,
   pkgsBuildTarget,
+  pkgsTargetTarget,
   libxcrypt,
   disableGdbPlugin ?
     !enablePlugin
@@ -102,12 +103,15 @@ let
   #   "14.2.1.20250322" -> "14.2.1"
   #   "14.2.0" -> "14.2.0"
   baseVersion = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
-
   disableBootstrap = atLeast11 && !stdenv.hostPlatform.isDarwin && (atLeast12 -> !profiledCompiler);
 
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
-  targetConfig =
-    if (!lib.systems.equals targetPlatform hostPlatform) then targetPlatform.config else null;
+  targetConfig' =
+    targetPlatform.config
+    + lib.optionalString targetPlatform.isFreeBSD (
+      lib.versions.major targetPackages.stdenv.cc.libc.version
+    );
+  targetConfig = if (!lib.systems.equals targetPlatform hostPlatform) then targetConfig' else null;
 
   patches = callFile ./patches { };
 
@@ -128,6 +132,7 @@ let
       hostPlatform
       targetPlatform
       targetConfig
+      targetConfig'
       patches
       crossMingw
       stageNameAddon
@@ -177,6 +182,7 @@ let
       patchelf
       perl
       pkgsBuildTarget
+      pkgsTargetTarget
       profiledCompiler
       reproducibleBuild
       staticCompiler
@@ -479,6 +485,7 @@ pipe
           langCC
           langJit
           targetPlatform
+          targetConfig
           hostPlatform
           withoutTargetLibc
           enableShared
