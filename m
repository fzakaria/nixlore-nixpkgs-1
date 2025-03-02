From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mangohud: add option to disable x11 support
Date: Sun, 02 Mar 2025 23:21:56 +0000
Message-ID: <386505.patch.1e41a945431b@nixpkgs.nixlore.dev>
In-Reply-To: <386505@nixpkgs.nixlore.dev>
References: <386505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386505/commits/1e41a945431b6918bdff1a869635a0ee8904c937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids the following error (the application works anyway) on wayland only systems:
[2025-03-03 22:53:17.287] [MANGOHUD] [error] [loader_x11.cpp:19] Failed to open 64bit libX11.so.6: libX11.so.6: cannot open shared object file: No such file or directory
[2025-03-03 22:53:17.287] [MANGOHUD] [error] [shared_x11.cpp:23] X11 loader failed to load
---
 pkgs/tools/graphics/mangohud/default.nix | 39 ++++++++++++++----------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index d020b3bb6376..ec4fd440f2c8 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -25,16 +25,20 @@
   wayland,
   nlohmann_json,
   spdlog,
+  libxkbcommon,
   glew,
   glfw,
   xorg,
+  x11Support ? true,
   nvidiaSupport ? true,
   gamescopeSupport ? true, # build mangoapp and mangohudctl
   lowerBitnessSupport ? stdenv.hostPlatform.isx86_64, # Support 32 bit on 64bit
   nix-update-script,
-  libxkbcommon,
 }:
 
+assert lib.assertMsg (nvidiaSupport -> x11Support) "nvidiaSupport requires x11Support";
+assert lib.assertMsg (gamescopeSupport -> x11Support) "gamescopeSupport requires x11Support";
+
 let
   # Derived from subprojects/imgui.wrap
   imgui = rec {
@@ -162,6 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-Dwith_wayland=enabled"
       "-Duse_system_spdlog=enabled"
       "-Dtests=disabled" # amdgpu test segfaults in nix sandbox
+      (lib.mesonEnable "with_x11" x11Support)
       (lib.mesonEnable "with_xnvctrl" nvidiaSupport)
     ]
     ++ lib.optionals gamescopeSupport [
@@ -169,32 +174,34 @@ stdenv.mkDerivation (finalAttrs: {
       "-Dmangohudctl=true"
     ];
 
-  nativeBuildInputs = [
-    addDriverRunpath
-    glslang
-    mako
-    meson
-    ninja
-    pkg-config
-    unzip
-
-    # Only the headers are used from these packages
-    # The corresponding libraries are loaded at runtime from the app's runpath
-    libX11
-    wayland
-  ] ++ lib.optional nvidiaSupport libXNVCtrl;
+  nativeBuildInputs =
+    [
+      addDriverRunpath
+      glslang
+      mako
+      meson
+      ninja
+      pkg-config
+      unzip
+
+      # Only the headers are used from these packages
+      # The corresponding libraries are loaded at runtime from the app's runpath
+      wayland
+    ]
+    ++ lib.optional x11Support libX11
+    ++ lib.optional nvidiaSupport libXNVCtrl;
 
   buildInputs =
     [
       dbus
       nlohmann_json
       spdlog
+      libxkbcommon # required by x11 or wayland support
     ]
     ++ lib.optionals gamescopeSupport [
       glew
       glfw
       xorg.libXrandr
-      libxkbcommon
     ];
 
   doCheck = true;
