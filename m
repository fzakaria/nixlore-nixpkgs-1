From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] modrinth-app: cleanup
Date: Thu, 22 Aug 2024 08:18:56 +0000
Message-ID: <336494.patch.c2fd5dfb850c@nixpkgs.nixlore.dev>
In-Reply-To: <336494@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494/commits/c2fd5dfb850cfab24a47010f56baac5720d08d3f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Namely the broken recursion structure and meta-attributes in the wrapper
---
 .../mo/modrinth-app-unwrapped/package.nix     | 52 ++++++++-------
 pkgs/by-name/mo/modrinth-app/package.nix      | 66 ++++++++++++-------
 2 files changed, 70 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index 31a9296fd5e1..06c01e9fd13e 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -4,27 +4,29 @@
   fetchFromGitHub,
   rustPlatform,
   buildGoModule,
-  nix-update-script,
-  modrinth-app-unwrapped,
   cargo-tauri,
+  darwin,
   desktop-file-utils,
   esbuild,
-  darwin,
   libsoup,
-  pnpm_8,
+  nix-update-script,
   nodejs,
   openssl,
   pkg-config,
-  webkitgtk_4_0,
-}:
+  pnpm_8,
+  webkitgtk_4_0, }:
+
+let
+  pnpm = pnpm_8;
+in
 rustPlatform.buildRustPackage rec {
   pname = "modrinth-app-unwrapped";
   version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "modrinth";
-    repo = "theseus";
-    rev = "v${modrinth-app-unwrapped.version}";
+    repo = "code";
+    rev = "refs/tags/v${version}";
     hash = "sha256-JWR0e2vOBvOLosr22Oo2mAlR0KAhL+261RRybhNctlM=";
   };
 
@@ -35,7 +37,7 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  pnpmDeps = pnpm_8.fetchDeps {
+  pnpmDeps = pnpm.fetchDeps {
     inherit pname version src;
     sourceRoot = "${src.name}/theseus_gui";
     hash = "sha256-g/uUGfC9TQh0LE8ed51oFY17FySoeTvfaeEpzpNeMao=";
@@ -45,9 +47,9 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     cargo-tauri.hook
     desktop-file-utils
-    pnpm_8.configHook
     nodejs
     pkg-config
+    pnpm.configHook
   ];
 
   buildInputs =
@@ -69,16 +71,21 @@ rustPlatform.buildRustPackage rec {
   env = {
     ESBUILD_BINARY_PATH = lib.getExe (
       esbuild.override {
-        buildGoModule = args: buildGoModule (args // rec {
-          version = "0.20.2";
-          src = fetchFromGitHub {
-            owner = "evanw";
-            repo = "esbuild";
-            rev = "v${version}";
-            hash = "sha256-h/Vqwax4B4nehRP9TaYbdixAZdb1hx373dNxNHvDrtY=";
-          };
-          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-        });
+        buildGoModule =
+          args:
+          buildGoModule (
+            args
+            // rec {
+              version = "0.20.2";
+              src = fetchFromGitHub {
+                owner = "evanw";
+                repo = "esbuild";
+                rev = "refs/tags/v${version}";
+                hash = "sha256-h/Vqwax4B4nehRP9TaYbdixAZdb1hx373dNxNHvDrtY=";
+              };
+              vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+            }
+          );
       }
     );
   };
@@ -108,15 +115,14 @@ rustPlatform.buildRustPackage rec {
       A unique, open source launcher that allows you to play your favorite mods,
       and keep them up to date, all in one neat little package
     '';
-    mainProgram = "modrinth-app";
     homepage = "https://modrinth.com";
-    changelog = "https://github.com/modrinth/theseus/releases/tag/v${modrinth-app-unwrapped.version}";
+    changelog = "https://github.com/modrinth/theseus/releases/tag/v${version}";
     license = with lib.licenses; [
       gpl3Plus
       unfreeRedistributable
     ];
     maintainers = with lib.maintainers; [ getchoo ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = with lib; platforms.linux ++ platforms.darwin;
     # this builds on architectures like aarch64, but the launcher itself does not support them yet
     broken = !stdenv.hostPlatform.isx86_64;
   };
diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index c92b6319d5a5..7fcae5253cc1 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -3,10 +3,8 @@
   stdenv,
   symlinkJoin,
   modrinth-app-unwrapped,
-  wrapGAppsHook3,
   addDriverRunpath,
   flite,
-  glib,
   glib-networking,
   jdk8,
   jdk17,
@@ -19,8 +17,10 @@
   libGL,
   libpulseaudio,
   udev,
+  wrapGAppsHook3,
   xorg,
 }:
+
 symlinkJoin rec {
   name = "${pname}-${version}";
   pname = "modrinth-app";
@@ -28,37 +28,41 @@ symlinkJoin rec {
 
   paths = [ modrinth-app-unwrapped ];
 
-  buildInputs = [
-    glib
-    glib-networking
-  ];
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
+  buildInputs = [ glib-networking ];
+
+  runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (
+    lib.makeLibraryPath [
+      addDriverRunpath.driverLink
+
+      # glfw
+      libGL
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXext
+      xorg.libXrandr
+      xorg.libXxf86vm
 
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ];
+      # lwjgl
+      stdenv.cc.cc.lib
 
-  runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (lib.makeLibraryPath [
-    addDriverRunpath.driverLink
-    flite # narrator support
+      # narrator support
+      flite
 
-    udev # oshi
+      # openal
+      libpulseaudio
 
-    # lwjgl
-    libGL
-    libpulseaudio
-    stdenv.cc.cc.lib
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXext
-    xorg.libXxf86vm
-    xorg.libXrandr
-  ]);
+      # oshi
+      udev
+    ]
+  );
 
   postBuild = ''
     gappsWrapperArgs+=(
       --prefix PATH : ${lib.makeSearchPath "bin/java" jdks}
       ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        --prefix PATH : ${lib.makeBinPath [xorg.xrandr]}
+        --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
         --set LD_LIBRARY_PATH $runtimeDependencies
       ''}
     )
@@ -66,5 +70,17 @@ symlinkJoin rec {
     wrapGAppsHook
   '';
 
-  inherit (modrinth-app-unwrapped) meta;
+  meta = {
+    inherit (modrinth-app-unwrapped.meta)
+      description
+      longDescription
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      broken
+      ;
+  };
 }
