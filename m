From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] weylus: modernize derivation
Date: Thu, 20 Mar 2025 16:24:37 +0000
Message-ID: <391603.patch.17469c4e4062@nixpkgs.nixlore.dev>
In-Reply-To: <391603@nixpkgs.nixlore.dev>
References: <391603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391603/commits/17469c4e40622733bb95554992f84ed2a4b30ff3
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/weylus/default.nix | 121 +++++++++---------
 1 file changed, 57 insertions(+), 64 deletions(-)

diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
index ce39d896e8db..2ad897d8d921 100644
--- a/pkgs/applications/graphics/weylus/default.nix
+++ b/pkgs/applications/graphics/weylus/default.nix
@@ -1,94 +1,87 @@
 {
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  makeWrapper,
+  autoconf,
+  cmake,
   dbus,
+  fetchFromGitHub,
   ffmpeg,
-  x264,
-  libva,
+  git,
   gst_all_1,
-  xorg,
+  lib,
   libdrm,
-  pkg-config,
+  libtool,
+  libva,
+  libxkbcommon,
+  makeWrapper,
+  nix-update-script,
   pango,
   pipewire,
-  cmake,
-  git,
-  autoconf,
-  libtool,
+  pkg-config,
+  rustPlatform,
+  stdenv,
   typescript,
-  ApplicationServices,
-  Carbon,
-  Cocoa,
-  VideoToolbox,
-  libxkbcommon,
+  versionCheckHook,
+  xorg,
+  x264,
   wayland,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "weylus";
   version = "0.11.4-unstable-2025-02-24";
 
   src = fetchFromGitHub {
     owner = "H-M-H";
-    repo = pname;
+    repo = "Weylus";
     rev = "5202806798ccca67c24da52ba51ee50b973b7089";
-    sha256 = "sha256-lx1ZVp5DkQiL9/vw6PAZ34Lge+K8dfEVh6vLnCUNf7M=";
+    hash = "sha256-lx1ZVp5DkQiL9/vw6PAZ34Lge+K8dfEVh6vLnCUNf7M=";
   };
 
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-dLhlYOrLjoBSRGDJB0qTEIb+oGnp9X+ADHddpYITdl8=";
+
+  nativeBuildInputs = [
+    autoconf
+    cmake
+    git
+    libtool
+    makeWrapper
+    pkg-config
+    typescript
+  ];
+
   buildInputs =
     [
       ffmpeg
       x264
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      ApplicationServices
-      Carbon
-      Cocoa
-      VideoToolbox
-    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       dbus
-      libva
       gst_all_1.gst-plugins-base
+      libdrm
+      libva
+      libxkbcommon
+      pango
+      xorg.libXcomposite
+      xorg.libXcursor
       xorg.libXext
+      xorg.libXfixes
       xorg.libXft
+      xorg.libXi
       xorg.libXinerama
-      xorg.libXcursor
+      xorg.libXrandr
       xorg.libXrender
-      xorg.libXfixes
       xorg.libXtst
-      xorg.libXrandr
-      xorg.libXcomposite
-      xorg.libXi
       xorg.libXv
-      pango
-      libdrm
-      libxkbcommon
       wayland
     ];
 
-  nativeBuildInputs =
-    [
-      cmake
-      git
-      typescript
-      makeWrapper
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      pkg-config
-      autoconf
-      libtool
-    ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-dLhlYOrLjoBSRGDJB0qTEIb+oGnp9X+ADHddpYITdl8=";
-
   cargoBuildFlags = [ "--features=ffmpeg-system" ];
   cargoTestFlags = [ "--features=ffmpeg-system" ];
 
+  postUnpack = ''
+    substituteInPlace source/Cargo.toml --replace-fail "version = \"0.11.4\"" "version = \"${finalAttrs.version}\""
+  '';
+
   postFixup =
     let
       GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
@@ -100,22 +93,22 @@ rustPlatform.buildRustPackage rec {
       wrapProgram $out/bin/weylus --prefix GST_PLUGIN_PATH : ${GST_PLUGIN_PATH}
     '';
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -vDm755 weylus.desktop $out/share/applications/weylus.desktop
   '';
 
-  env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-incompatible-pointer-types"
-    ];
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
+  meta = {
     description = "Use your tablet as graphic tablet/touch screen on your computer";
-    mainProgram = "weylus";
     homepage = "https://github.com/H-M-H/Weylus";
-    license = with licenses; [ agpl3Only ];
-    maintainers = with maintainers; [ lom ];
+    license = with lib.licenses; [ agpl3Only ];
+    mainProgram = "weylus";
+    maintainers = with lib.maintainers; [ lom ];
+    platforms = lib.platforms.unix;
   };
-}
+})
