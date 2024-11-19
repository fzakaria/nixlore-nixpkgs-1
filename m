From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 14:48:11 +0000
Message-ID: <357294.patch.30a0cb52fdd7@nixpkgs.nixlore.dev>
In-Reply-To: <357294@nixpkgs.nixlore.dev>
References: <357294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357294/commits/30a0cb52fdd747077380ecf5d5054e3a84aeb64b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awatcher/package.nix       | 11 +--
 pkgs/by-name/fa/faircamp/package.nix       | 47 +++++++------
 pkgs/by-name/hy/hyperspeedcube/package.nix | 79 +++++++++++-----------
 pkgs/by-name/pi/pict-rs/0.3.nix            | 35 ++++++----
 pkgs/by-name/rm/rmenu/package.nix          | 21 +++---
 pkgs/by-name/to/topiary/package.nix        | 14 ++--
 pkgs/by-name/tr/treedome/package.nix       | 41 +++++------
 7 files changed, 134 insertions(+), 114 deletions(-)

diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
index a1960efd1a74..a2fbb0b7173d 100644
--- a/pkgs/by-name/aw/awatcher/package.nix
+++ b/pkgs/by-name/aw/awatcher/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, openssl
-, pkg-config
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/fa/faircamp/package.nix b/pkgs/by-name/fa/faircamp/package.nix
index 0f9155fe1b89..080cebf1e50d 100644
--- a/pkgs/by-name/fa/faircamp/package.nix
+++ b/pkgs/by-name/fa/faircamp/package.nix
@@ -1,18 +1,19 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitea
-, fetchpatch
-, makeWrapper
-, pkg-config
-, glib
-, libopus
-, vips
-, ffmpeg
-, callPackage
-, darwin
-, testers
-, faircamp
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitea,
+  fetchpatch,
+  makeWrapper,
+  pkg-config,
+  glib,
+  libopus,
+  vips,
+  ffmpeg,
+  callPackage,
+  darwin,
+  testers,
+  faircamp,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -49,13 +50,15 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    glib
-    libopus
-    vips
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.CoreServices
-  ];
+  buildInputs =
+    [
+      glib
+      libopus
+      vips
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.CoreServices
+    ];
 
   postInstall = ''
     wrapProgram $out/bin/faircamp \
diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
index 79616e0a6762..870ad595038d 100644
--- a/pkgs/by-name/hy/hyperspeedcube/package.nix
+++ b/pkgs/by-name/hy/hyperspeedcube/package.nix
@@ -1,41 +1,42 @@
-{ cmake
-, alsa-lib
-, atk
-, cairo
-, directx-shader-compiler
-, expat
-, fetchFromGitHub
-, fontconfig
-, freetype
-, gdk-pixbuf
-, glib
-, gtk3
-, harfbuzz
-, lib
-, libGL
-, libX11
-, libxcb
-, libXcursor
-, libXi
-, libxkbcommon
-, libXrandr
-, makeWrapper
-, mold
-, pango
-, pkg-config
-, python3
-, rustPlatform
-, shaderc
-, vulkan-extension-layer
-, vulkan-headers
-, vulkan-loader
-, vulkan-tools
-, vulkan-tools-lunarg
-, vulkan-validation-layers
-, wayland
-, wrapGAppsHook3
-, yq
-, zlib
+{
+  cmake,
+  alsa-lib,
+  atk,
+  cairo,
+  directx-shader-compiler,
+  expat,
+  fetchFromGitHub,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  harfbuzz,
+  lib,
+  libGL,
+  libX11,
+  libxcb,
+  libXcursor,
+  libXi,
+  libxkbcommon,
+  libXrandr,
+  makeWrapper,
+  mold,
+  pango,
+  pkg-config,
+  python3,
+  rustPlatform,
+  shaderc,
+  vulkan-extension-layer,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-tools,
+  vulkan-tools-lunarg,
+  vulkan-validation-layers,
+  wayland,
+  wrapGAppsHook3,
+  yq,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -52,7 +53,7 @@ rustPlatform.buildRustPackage rec {
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
-     "key-names-1.5.1" = "sha256-ZO3mlCoUHCaMnxD2vQno6GNx0+JmwZ8OiqpyveiVfvc=";
+      "key-names-1.5.1" = "sha256-ZO3mlCoUHCaMnxD2vQno6GNx0+JmwZ8OiqpyveiVfvc=";
     };
   };
 
diff --git a/pkgs/by-name/pi/pict-rs/0.3.nix b/pkgs/by-name/pi/pict-rs/0.3.nix
index 9e7ad6e3d204..9a82059c96d9 100644
--- a/pkgs/by-name/pi/pict-rs/0.3.nix
+++ b/pkgs/by-name/pi/pict-rs/0.3.nix
@@ -1,14 +1,15 @@
-{ stdenv
-, lib
-, fetchFromGitea
-, rustPlatform
-, makeWrapper
-, protobuf
-, Security
-, imagemagick
-, ffmpeg
-, exiftool
-, nixosTests
+{
+  stdenv,
+  lib,
+  fetchFromGitea,
+  rustPlatform,
+  makeWrapper,
+  protobuf,
+  Security,
+  imagemagick,
+  ffmpeg,
+  exiftool,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,10 +40,18 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram "$out/bin/pict-rs" \
-        --prefix PATH : "${lib.makeBinPath [ imagemagick ffmpeg exiftool ]}"
+        --prefix PATH : "${
+          lib.makeBinPath [
+            imagemagick
+            ffmpeg
+            exiftool
+          ]
+        }"
   '';
 
-  passthru.tests = { inherit (nixosTests) pict-rs; };
+  passthru.tests = {
+    inherit (nixosTests) pict-rs;
+  };
 
   meta = with lib; {
     description = "Simple image hosting service";
diff --git a/pkgs/by-name/rm/rmenu/package.nix b/pkgs/by-name/rm/rmenu/package.nix
index f5abbc9dd65a..d5b2bd3a9085 100644
--- a/pkgs/by-name/rm/rmenu/package.nix
+++ b/pkgs/by-name/rm/rmenu/package.nix
@@ -1,13 +1,14 @@
-{ fetchFromGitHub
-, glib
-, gtk3
-, lib
-, libsoup_3
-, networkmanager
-, pkg-config
-, rustPlatform
-, webkitgtk_4_1
-, wrapGAppsHook3
+{
+  fetchFromGitHub,
+  glib,
+  gtk3,
+  lib,
+  libsoup_3,
+  networkmanager,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "rmenu";
diff --git a/pkgs/by-name/to/topiary/package.nix b/pkgs/by-name/to/topiary/package.nix
index 6be5eedcca5f..ae6939fb1aed 100644
--- a/pkgs/by-name/to/topiary/package.nix
+++ b/pkgs/by-name/to/topiary/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, nix-update-script
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,7 +32,10 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  cargoBuildFlags = [ "-p" "topiary-cli" ];
+  cargoBuildFlags = [
+    "-p"
+    "topiary-cli"
+  ];
   cargoTestFlags = cargoBuildFlags;
 
   env.TOPIARY_LANGUAGE_DIR = "${placeholder "out"}/share/queries";
diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
index bd355787d487..273142885a1c 100644
--- a/pkgs/by-name/tr/treedome/package.nix
+++ b/pkgs/by-name/tr/treedome/package.nix
@@ -1,23 +1,24 @@
-{ lib
-, cargo-tauri_1
-, cmake
-, dbus
-, fetchgit
-, fetchYarnDeps
-, freetype
-, gsettings-desktop-schemas
-, gtk3
-, libsoup
-, stdenv
-, yarnConfigHook
-, yarnBuildHook
-, nodejs
-, openssl
-, pkg-config
-, rustPlatform
-, webkitgtk_4_0
-, wrapGAppsHook3
-, sqlite
+{
+  lib,
+  cargo-tauri_1,
+  cmake,
+  dbus,
+  fetchgit,
+  fetchYarnDeps,
+  freetype,
+  gsettings-desktop-schemas,
+  gtk3,
+  libsoup,
+  stdenv,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_0,
+  wrapGAppsHook3,
+  sqlite,
 }:
 
 let
