From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SDL2_mixer: fix configure warnings
Date: Sat, 26 Apr 2025 16:06:41 +0000
Message-ID: <402066.patch.40b9d94a3a92@nixpkgs.nixlore.dev>
In-Reply-To: <402066@nixpkgs.nixlore.dev>
References: <402066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402066/commits/40b9d94a3a92d9c33c1121b026b728a483d3afc8
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_mixer/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_mixer/package.nix b/pkgs/by-name/sd/SDL2_mixer/package.nix
index a6e72607cc80..e3a8040a66de 100644
--- a/pkgs/by-name/sd/SDL2_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL2_mixer/package.nix
@@ -14,9 +14,11 @@
   smpeg2,
   stdenv,
   timidity,
+  wavpack,
+  libxmp,
+  game-music-emu,
   # Boolean flags
   enableSdltest ? (!stdenv.hostPlatform.isDarwin),
-  enableSmpegtest ? (!stdenv.hostPlatform.isDarwin),
 }:
 
 let
@@ -54,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     mpg123
     opusfile
     smpeg2
+    wavpack
+    libxmp
+    game-music-emu
     # MIDI patterns
     timidity
   ];
@@ -66,14 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   configureFlags = [
-    (lib.enableFeature false "music-ogg-shared")
-    (lib.enableFeature false "music-flac-shared")
     (lib.enableFeature false "music-mod-modplug-shared")
     (lib.enableFeature false "music-mp3-mpg123-shared")
     (lib.enableFeature false "music-opus-shared")
     (lib.enableFeature false "music-midi-fluidsynth-shared")
     (lib.enableFeature enableSdltest "sdltest")
-    (lib.enableFeature enableSmpegtest "smpegtest")
     # override default path to allow MIDI files to be played
     (lib.withFeatureAs true "timidity-cfg" "${timidity}/share/timidity/timidity.cfg")
   ];
