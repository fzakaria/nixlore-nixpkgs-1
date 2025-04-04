From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ltris: 1.2.8 -> 2.0.3
Date: Fri, 04 Apr 2025 18:41:39 +0000
Message-ID: <396087.patch.937f87321865@nixpkgs.nixlore.dev>
In-Reply-To: <396087@nixpkgs.nixlore.dev>
References: <396087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396087/commits/937f873218656658eea12162c926c0cd4e926dfa
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltris/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lt/ltris/package.nix b/pkgs/by-name/lt/ltris/package.nix
index 8e0f4ba3cd5f..6ff26d57b6c5 100644
--- a/pkgs/by-name/lt/ltris/package.nix
+++ b/pkgs/by-name/lt/ltris/package.nix
@@ -1,24 +1,28 @@
 {
   lib,
-  SDL,
-  SDL_mixer,
+  sdl2-compat,
+  SDL2_mixer,
+  SDL2_image,
+  SDL2_ttf,
   directoryListingUpdater,
   fetchurl,
   stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "lgames-ltris";
-  version = "1.2.8";
+  pname = "ltris";
+  version = "2.0.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/lgames/ltris-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2e5haaU2pqkBk82qiF/3HQgSBVPHP09UwW+TQqpGUqA=";
+    url = "mirror://sourceforge/lgames/ltris2-${finalAttrs.version}.tar.gz";
+    hash = "sha256-+w8WTASYj/AWcBg9W3dmZ0cyCmlZNhDZ0l/WwhRfJRk=";
   };
 
   buildInputs = [
-    SDL
-    SDL_mixer
+    sdl2-compat
+    SDL2_mixer
+    SDL2_image
+    SDL2_ttf
   ];
 
   hardeningDisable = [ "format" ];
@@ -32,10 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://lgames.sourceforge.io/LTris/";
     description = "Tetris clone from the LGames series";
-    license = with lib.licenses; [ gpl2Plus ];
-    mainProgram = "ltris";
+    license = with lib.licenses; [ gpl3Plus ];
+    mainProgram = "ltris2";
     maintainers = with lib.maintainers; [ ];
-    inherit (SDL.meta) platforms;
+    platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin;
   };
 })
