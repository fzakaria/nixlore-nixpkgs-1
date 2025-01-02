From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] SDL_ttf: fix cross / strictDeps build
Date: Thu, 02 Jan 2025 14:38:39 +0000
Message-ID: <370256.patch.8a5f060b32da@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/8a5f060b32dad9ef86b783bca141e8aed8c70262
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_ttf/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_ttf/package.nix b/pkgs/by-name/sd/SDL_ttf/package.nix
index d243dc90ab12..df6ce3b42ec7 100644
--- a/pkgs/by-name/sd/SDL_ttf/package.nix
+++ b/pkgs/by-name/sd/SDL_ttf/package.nix
@@ -33,10 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
   ];
 
-  nativeBuildInputs = [
-    SDL
-    freetype
-  ];
+  # pass in correct *-config for cross builds
+  env.SDL_CONFIG = lib.getExe' SDL.dev "sdl-config";
+  env.FREETYPE_CONFIG = lib.getExe' freetype.dev "freetype-config";
 
   configureFlags = [
     (lib.enableFeature enableSdltest "sdltest")
