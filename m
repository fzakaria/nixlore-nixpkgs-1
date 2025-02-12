From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mangohud: format using nixfmt-rfc-style
Date: Wed, 12 Feb 2025 00:12:06 +0000
Message-ID: <381317.patch.e97b930738ce@nixpkgs.nixlore.dev>
In-Reply-To: <381317@nixpkgs.nixlore.dev>
References: <381317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381317/commits/e97b930738ce50229dda77118824fac521329b0b
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mangohud/default.nix | 156 +++++++++++++----------
 1 file changed, 88 insertions(+), 68 deletions(-)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 034d74d7fbd3..81411fb132fe 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -1,39 +1,40 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, fetchFromGitHub
-, fetchurl
-, replaceVars
-, coreutils
-, curl
-, gnugrep
-, gnused
-, xdg-utils
-, dbus
-, hwdata
-, mangohud32
-, addDriverRunpath
-, appstream
-, git
-, glslang
-, mako
-, mesa-demos
-, meson
-, ninja
-, pkg-config
-, unzip
-, libXNVCtrl
-, wayland
-, libX11
-, nlohmann_json
-, spdlog
-, glew
-, glfw
-, xorg
-, gamescopeSupport ? true # build mangoapp and mangohudctl
-, lowerBitnessSupport ? stdenv.hostPlatform.isx86_64 # Support 32 bit on 64bit
-, nix-update-script
-, libxkbcommon
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchFromGitHub,
+  fetchurl,
+  replaceVars,
+  coreutils,
+  curl,
+  gnugrep,
+  gnused,
+  xdg-utils,
+  dbus,
+  hwdata,
+  mangohud32,
+  addDriverRunpath,
+  appstream,
+  git,
+  glslang,
+  mako,
+  mesa-demos,
+  meson,
+  ninja,
+  pkg-config,
+  unzip,
+  libXNVCtrl,
+  wayland,
+  libX11,
+  nlohmann_json,
+  spdlog,
+  glew,
+  glfw,
+  xorg,
+  gamescopeSupport ? true, # build mangoapp and mangohudctl
+  lowerBitnessSupport ? stdenv.hostPlatform.isx86_64, # Support 32 bit on 64bit
+  nix-update-script,
+  libxkbcommon,
 }:
 
 let
@@ -104,7 +105,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cj/F/DWUDm2AHTJvHgkKa+KdIrfxPWLzI570Dp4VFhs=";
   };
 
-  outputs = [ "out" "doc" "man" ];
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
 
   # Unpack subproject sources
   postUnpack = ''
@@ -145,11 +150,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace bin/mangohud.in \
-      --subst-var-by libraryPath ${lib.makeSearchPath "lib/mangohud" ([
-        (placeholder "out")
-      ] ++ lib.optionals lowerBitnessSupport [
-        mangohud32
-      ])} \
+      --subst-var-by libraryPath ${
+        lib.makeSearchPath "lib/mangohud" (
+          [
+            (placeholder "out")
+          ]
+          ++ lib.optionals lowerBitnessSupport [
+            mangohud32
+          ]
+        )
+      } \
       --subst-var-by version "${finalAttrs.version}" \
       --subst-var-by dataDir ${placeholder "out"}/share
 
@@ -161,15 +171,17 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  mesonFlags = [
-    "-Dwith_wayland=enabled"
-    "-Duse_system_spdlog=enabled"
-    "-Dtests=${if finalAttrs.finalPackage.doCheck then "enabled" else "disabled"}"
-  ] ++ lib.optionals gamescopeSupport [
-    "-Dmangoapp=true"
-    "-Dmangoapp_layer=true"
-    "-Dmangohudctl=true"
-  ];
+  mesonFlags =
+    [
+      "-Dwith_wayland=enabled"
+      "-Duse_system_spdlog=enabled"
+      "-Dtests=${if finalAttrs.finalPackage.doCheck then "enabled" else "disabled"}"
+    ]
+    ++ lib.optionals gamescopeSupport [
+      "-Dmangoapp=true"
+      "-Dmangoapp_layer=true"
+      "-Dmangohudctl=true"
+    ];
 
   nativeBuildInputs = [
     addDriverRunpath
@@ -188,16 +200,18 @@ stdenv.mkDerivation (finalAttrs: {
     libX11
   ];
 
-  buildInputs = [
-    dbus
-    nlohmann_json
-    spdlog
-  ] ++ lib.optionals gamescopeSupport [
-    glew
-    glfw
-    xorg.libXrandr
-    libxkbcommon
-  ];
+  buildInputs =
+    [
+      dbus
+      nlohmann_json
+      spdlog
+    ]
+    ++ lib.optionals gamescopeSupport [
+      glew
+      glfw
+      xorg.libXrandr
+      libxkbcommon
+    ];
 
   doCheck = true;
 
@@ -224,20 +238,23 @@ stdenv.mkDerivation (finalAttrs: {
         "i686-linux" = "x86";
       };
       layerPlatform = archMap."${stdenv.hostPlatform.system}" or null;
-      # We need to give the different layers separate names or else the loader
-      # might try the 32-bit one first, fail and not attempt to load the 64-bit
-      # layer under the same name.
     in
+    # We need to give the different layers separate names or else the loader
+    # might try the 32-bit one first, fail and not attempt to load the 64-bit
+    # layer under the same name.
     lib.optionalString (layerPlatform != null) ''
       substituteInPlace $out/share/vulkan/implicit_layer.d/MangoHud.${layerPlatform}.json \
         --replace "VK_LAYER_MANGOHUD_overlay" "VK_LAYER_MANGOHUD_overlay_${toString stdenv.hostPlatform.parsed.cpu.bits}"
-    '' + ''
+    ''
+    + ''
       # Add OpenGL driver and libXNVCtrl paths to RUNPATH to support NVIDIA cards
       addDriverRunpath "$out/lib/mangohud/libMangoHud.so"
       patchelf --add-rpath ${libXNVCtrl}/lib "$out/lib/mangohud/libMangoHud.so"
-    '' + lib.optionalString gamescopeSupport ''
+    ''
+    + lib.optionalString gamescopeSupport ''
       addDriverRunpath "$out/bin/mangoapp"
-    '' + lib.optionalString finalAttrs.finalPackage.doCheck ''
+    ''
+    + lib.optionalString finalAttrs.finalPackage.doCheck ''
       # libcmocka.so is only used for tests
       rm "$out/lib/libcmocka.so"
     '';
@@ -250,6 +267,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/flightlessmango/MangoHud/releases/tag/v${finalAttrs.version}";
     platforms = platforms.linux;
     license = licenses.mit;
-    maintainers = with maintainers; [ kira-bruneau zeratax ];
+    maintainers = with maintainers; [
+      kira-bruneau
+      zeratax
+    ];
   };
 })
