From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] SDL2: reorder input set
Date: Fri, 06 Sep 2024 12:40:06 +0000
Message-ID: <340077.patch.71d9a1d2c4dd@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/71d9a1d2c4dd4e96677306fb18822cc17fd45921
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 76 ++++++++++++++++----------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index 48743ee2f4d0..db1c02c2bc72 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -1,62 +1,62 @@
 {
   lib,
-  stdenv,
+  alsa-lib,
+  audiofile,
   config,
   darwin,
+  dbus,
   fetchFromGitHub,
-  nix-update-script,
-  pkg-config,
-  libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
-  openglSupport ? libGLSupported,
+  ibus,
   libGL,
-  alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  alsa-lib,
-  x11Support ? !stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isAndroid,
-  libX11,
-  xorgproto,
   libICE,
-  libXi,
+  libX11,
   libXScrnSaver,
   libXcursor,
-  libXinerama,
   libXext,
-  libXxf86vm,
+  libXi,
+  libXinerama,
   libXrandr,
-  waylandSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  libXxf86vm,
+  libdecor,
+  libdrm,
+  libiconv,
+  libpulseaudio,
+  libxkbcommon,
+  mesa,
+  nix-update-script,
+  pipewire, # NOTE: must be built with SDL2 without pipewire support
+  pkg-config,
+  stdenv,
+  udev,
   wayland,
   wayland-protocols,
   wayland-scanner,
+  xorgproto,
+  # Boolean flags
+  alsaSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
+  dbusSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   drmSupport ? false,
-  libdrm,
-  mesa,
-  libxkbcommon,
-  dbusSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  dbus,
-  udevSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  udev,
   ibusSupport ? false,
-  ibus,
-  libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  libdecor,
-  pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  pipewire, # NOTE: must be built with SDL2 without pipewire support
-  pulseaudioSupport ?
-    config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  libpulseaudio,
-  audiofile,
-  libiconv,
+  libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
+  libdecorSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
+  openglSupport ? libGLSupported,
+  pipewireSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
+  pulseaudioSupport ? config.pulseaudio or stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
+  udevSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
+  waylandSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   withStatic ? stdenv.hostPlatform.isMinGW,
+  x11Support ? !stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isAndroid,
   # passthru.tests
-  testers,
-  guile-sdl2,
-  jazz2,
-  SDL2_ttf,
-  SDL2_net,
   SDL2_gfx,
-  SDL2_sound,
-  SDL2_mixer,
   SDL2_image,
+  SDL2_mixer,
+  SDL2_net,
+  SDL2_sound,
+  SDL2_ttf,
+  guile-sdl2,
+  jazz2,
   python3Packages,
+  testers,
 }:
 
 # NOTE: When editing this expression see if the same change applies to
