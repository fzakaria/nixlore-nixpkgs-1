From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_sound: fix cross build
Date: Mon, 23 Dec 2024 17:51:12 +0000
Message-ID: <367712.patch.c015257a4499@nixpkgs.nixlore.dev>
In-Reply-To: <367712@nixpkgs.nixlore.dev>
References: <367712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367712/commits/c015257a4499c330d4cd2f9436210506e30057b0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_sound/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_sound/package.nix b/pkgs/by-name/sd/SDL_sound/package.nix
index 2c32e32960da..189a2ac4f67f 100644
--- a/pkgs/by-name/sd/SDL_sound/package.nix
+++ b/pkgs/by-name/sd/SDL_sound/package.nix
@@ -19,10 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OZn9C7tIUomlK+FLL2i1ccuE44DMQzh+rfd49kx55t8=";
   };
 
-  nativeBuildInputs = [
-    SDL
-  ];
-
   buildInputs = [
     SDL
     flac
@@ -34,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature enableSdltest "sdltest")
   ];
 
+  env.SDL_CONFIG = lib.getExe' SDL.dev "sdl-config";
+
   strictDeps = true;
 
   meta = {
