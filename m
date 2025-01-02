From: "Nathan Regner" <nathanregner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGraalvm: fix build on x86_64-darwin
Date: Thu, 02 Jan 2025 21:34:06 +0000
Message-ID: <370386.patch.f0bd9a727a76@nixpkgs.nixlore.dev>
In-Reply-To: <370386@nixpkgs.nixlore.dev>
References: <370386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370386/commits/f0bd9a727a76d1b2b7be44dfb9a01842cfb7520d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83b526817ad2a8a834a46e290110617fe3391bf0)
---
 .../community-edition/buildGraalvm.nix        | 68 ++++++++++++-------
 .../graalvm/community-edition/default.nix     |  3 -
 2 files changed, 44 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index 8af494866e1b..ea4c6d1b282d 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -2,10 +2,11 @@
   lib,
   stdenv,
   alsa-lib,
+  apple-sdk_11,
   autoPatchelfHook,
   cairo,
   cups,
-  darwin,
+  darwinMinVersionHook,
   fontconfig,
   glib,
   glibc,
@@ -30,10 +31,12 @@ let
     "lib"
     "stdenv"
     "alsa-lib"
+    "apple-sdk_11"
     "autoPatchelfHook"
     "cairo"
     "cups"
     "darwin"
+    "darwinMinVersionHook"
     "fontconfig"
     "glib"
     "glibc"
@@ -122,34 +125,51 @@ let
       propagatedBuildInputs = [
         setJavaClassPath
         zlib
-      ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk_11_0.frameworks.Foundation;
-
-      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-        alsa-lib # libasound.so wanted by lib/libjsound.so
-        fontconfig
-        (lib.getLib stdenv.cc.cc) # libstdc++.so.6
-        xorg.libX11
-        xorg.libXext
-        xorg.libXi
-        xorg.libXrender
-        xorg.libXtst
       ];
 
+      buildInputs =
+        lib.optionals stdenv.hostPlatform.isLinux [
+          alsa-lib # libasound.so wanted by lib/libjsound.so
+          fontconfig
+          (lib.getLib stdenv.cc.cc) # libstdc++.so.6
+          xorg.libX11
+          xorg.libXext
+          xorg.libXi
+          xorg.libXrender
+          xorg.libXtst
+        ]
+        ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+          apple-sdk_11
+          (darwinMinVersionHook "11.0")
+        ]);
+
       postInstall =
         let
           cLibsAsFlags = (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") cLibs);
-          preservedNixVariables = [
-            "-ELOCALE_ARCHIVE"
-            "-ENIX_BINTOOLS"
-            "-ENIX_BINTOOLS_WRAPPER_TARGET_HOST_${stdenv.cc.suffixSalt}"
-            "-ENIX_BUILD_CORES"
-            "-ENIX_BUILD_TOP"
-            "-ENIX_CC"
-            "-ENIX_CC_WRAPPER_TARGET_HOST_${stdenv.cc.suffixSalt}"
-            "-ENIX_CFLAGS_COMPILE"
-            "-ENIX_HARDENING_ENABLE"
-            "-ENIX_LDFLAGS"
-          ];
+          preservedNixVariables =
+            [
+              "-ENIX_BINTOOLS"
+              "-ENIX_BINTOOLS_WRAPPER_TARGET_HOST_${stdenv.cc.suffixSalt}"
+              "-ENIX_BUILD_CORES"
+              "-ENIX_BUILD_TOP"
+              "-ENIX_CC"
+              "-ENIX_CC_WRAPPER_TARGET_HOST_${stdenv.cc.suffixSalt}"
+              "-ENIX_CFLAGS_COMPILE"
+              "-ENIX_HARDENING_ENABLE"
+              "-ENIX_LDFLAGS"
+            ]
+            ++ lib.optionals stdenv.hostPlatform.isLinux [
+              "-ELOCALE_ARCHIVE"
+            ]
+            ++ lib.optionals stdenv.hostPlatform.isDarwin [
+              "-EDEVELOPER_DIR"
+              "-EDEVELOPER_DIR_FOR_BUILD"
+              "-EDEVELOPER_DIR_FOR_TARGET"
+              "-EMACOSX_DEPLOYMENT_TARGET"
+              "-EMACOSX_DEPLOYMENT_TARGET_FOR_BUILD"
+              "-EMACOSX_DEPLOYMENT_TARGET_FOR_TARGET"
+              "-ENIX_APPLE_SDK_VERSION"
+            ];
           preservedNixVariablesAsFlags = (map (f: "--add-flags '${f}'") preservedNixVariables);
         in
         ''
diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index 7f534d748459..c4fc958fa8fa 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -4,9 +4,6 @@
 }:
 
 lib.makeScope pkgs.newScope (self: {
-  stdenv =
-    if pkgs.stdenv.hostPlatform.isDarwin then pkgs.darwin.apple_sdk_11_0.stdenv else pkgs.stdenv;
-
   buildGraalvm = self.callPackage ./buildGraalvm.nix;
 
   buildGraalvmProduct = self.callPackage ./buildGraalvmProduct.nix;
