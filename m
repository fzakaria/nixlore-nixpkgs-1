From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer: Fix mod support
Date: Sun, 15 Dec 2024 17:36:57 +0000
Message-ID: <365401.patch.3e5a7870c17c@nixpkgs.nixlore.dev>
In-Reply-To: <365401@nixpkgs.nixlore.dev>
References: <365401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365401/commits/3e5a7870c17c2c4a16574002f5e2dac45fbf6acc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mikmod flags are gathered via libmikmod-config, which isn't in PATH anymore due to strictDeps.

modplug, an alternative library for mod support, is found via pkg-config, and libopenmpt-modplug
is a compatibility library emulating modplug's API via the actively-maintained libopenmpt library.
---
 pkgs/by-name/sd/SDL_mixer/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index d1c96b7c0e11..e42592d5bc58 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -4,7 +4,7 @@
   fetchpatch,
   fetchurl,
   fluidsynth,
-  libmikmod,
+  libopenmpt-modplug,
   libogg,
   libvorbis,
   pkg-config,
@@ -63,6 +63,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Fix location of modplug header
+  postPatch = ''
+    substituteInPlace music_modplug.h \
+      --replace-fail '#include "modplug.h"' '#include <libmodplug/modplug.h>'
+  '';
+
   nativeBuildInputs = [
     SDL
     pkg-config
@@ -72,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL
     fluidsynth
-    libmikmod
+    libopenmpt-modplug
     libogg
     libvorbis
     smpeg
@@ -81,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     (lib.enableFeature false "music-ogg-shared")
     (lib.enableFeature false "music-mod-shared")
+    (lib.enableFeature true "music-mod-modplug")
     (lib.enableFeature enableNativeMidi "music-native-midi-gpl")
     (lib.enableFeature enableSdltest "sdltest")
     (lib.enableFeature enableSmpegtest "smpegtest")
