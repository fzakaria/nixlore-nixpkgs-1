From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mangohud: add option to disable nvidia support
Date: Sun, 02 Mar 2025 23:21:55 +0000
Message-ID: <386505.patch.c60fcad63c60@nixpkgs.nixlore.dev>
In-Reply-To: <386505@nixpkgs.nixlore.dev>
References: <386505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386505/commits/c60fcad63c6009671fc2c6352681ca5d04beb2be
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mangohud/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 8844acdb11c9..d020b3bb6376 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -28,6 +28,7 @@
   glew,
   glfw,
   xorg,
+  nvidiaSupport ? true,
   gamescopeSupport ? true, # build mangoapp and mangohudctl
   lowerBitnessSupport ? stdenv.hostPlatform.isx86_64, # Support 32 bit on 64bit
   nix-update-script,
@@ -161,6 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-Dwith_wayland=enabled"
       "-Duse_system_spdlog=enabled"
       "-Dtests=disabled" # amdgpu test segfaults in nix sandbox
+      (lib.mesonEnable "with_xnvctrl" nvidiaSupport)
     ]
     ++ lib.optionals gamescopeSupport [
       "-Dmangoapp=true"
@@ -179,9 +181,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Only the headers are used from these packages
     # The corresponding libraries are loaded at runtime from the app's runpath
     libX11
-    libXNVCtrl
     wayland
-  ];
+  ] ++ lib.optional nvidiaSupport libXNVCtrl;
 
   buildInputs =
     [
@@ -224,7 +225,7 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace $out/share/vulkan/implicit_layer.d/MangoHud.${layerPlatform}.json \
         --replace "VK_LAYER_MANGOHUD_overlay" "VK_LAYER_MANGOHUD_overlay_${toString stdenv.hostPlatform.parsed.cpu.bits}"
     ''
-    + ''
+    + lib.optionalString nvidiaSupport ''
       # Add OpenGL driver and libXNVCtrl paths to RUNPATH to support NVIDIA cards
       addDriverRunpath "$out/lib/mangohud/libMangoHud.so"
       patchelf --add-rpath ${libXNVCtrl}/lib "$out/lib/mangohud/libMangoHud.so"
