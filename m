From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mangohud: add option to disable waylandSupport
Date: Sun, 02 Mar 2025 23:21:57 +0000
Message-ID: <386505.patch.190a9a09c973@nixpkgs.nixlore.dev>
In-Reply-To: <386505@nixpkgs.nixlore.dev>
References: <386505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386505/commits/190a9a09c973fc11fe12f51dd50900a0e354b23f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mangohud/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index ec4fd440f2c8..28fd1e6971ef 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -21,8 +21,8 @@
   pkg-config,
   unzip,
   libX11,
-  libXNVCtrl,
   wayland,
+  libXNVCtrl,
   nlohmann_json,
   spdlog,
   libxkbcommon,
@@ -30,12 +30,17 @@
   glfw,
   xorg,
   x11Support ? true,
+  waylandSupport ? true,
   nvidiaSupport ? true,
   gamescopeSupport ? true, # build mangoapp and mangohudctl
   lowerBitnessSupport ? stdenv.hostPlatform.isx86_64, # Support 32 bit on 64bit
   nix-update-script,
 }:
 
+assert lib.assertMsg (
+  x11Support || waylandSupport
+) "either x11Support or waylandSupport should be enabled";
+
 assert lib.assertMsg (nvidiaSupport -> x11Support) "nvidiaSupport requires x11Support";
 assert lib.assertMsg (gamescopeSupport -> x11Support) "gamescopeSupport requires x11Support";
 
@@ -163,10 +168,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags =
     [
-      "-Dwith_wayland=enabled"
       "-Duse_system_spdlog=enabled"
       "-Dtests=disabled" # amdgpu test segfaults in nix sandbox
       (lib.mesonEnable "with_x11" x11Support)
+      (lib.mesonEnable "with_wayland" waylandSupport)
       (lib.mesonEnable "with_xnvctrl" nvidiaSupport)
     ]
     ++ lib.optionals gamescopeSupport [
@@ -183,12 +188,11 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       pkg-config
       unzip
-
-      # Only the headers are used from these packages
-      # The corresponding libraries are loaded at runtime from the app's runpath
-      wayland
     ]
+    # Only the headers are used from these packages
+    # The corresponding libraries are loaded at runtime from the app's runpath
     ++ lib.optional x11Support libX11
+    ++ lib.optional waylandSupport wayland
     ++ lib.optional nvidiaSupport libXNVCtrl;
 
   buildInputs =
@@ -196,8 +200,8 @@ stdenv.mkDerivation (finalAttrs: {
       dbus
       nlohmann_json
       spdlog
-      libxkbcommon # required by x11 or wayland support
     ]
+    ++ lib.optional (x11Support || waylandSupport) libxkbcommon
     ++ lib.optionals gamescopeSupport [
       glew
       glfw
