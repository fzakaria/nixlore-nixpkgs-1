From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] SDL_gfx: fix cross build
Date: Thu, 02 Jan 2025 14:38:34 +0000
Message-ID: <370256.patch.b3b3fe03c458@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/b3b3fe03c458a4e929705f36cddcbf87d21149a7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_gfx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_gfx/package.nix b/pkgs/by-name/sd/SDL_gfx/package.nix
index a6044b31790f..65711ff5e396 100644
--- a/pkgs/by-name/sd/SDL_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL_gfx/package.nix
@@ -16,13 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-37FaxfjOeklS3BLSrtl0dRjF5rM1wOMWNtI/k8Yw9Bk=";
   };
 
-  nativeBuildInputs = [ SDL ];
-
   buildInputs = [ SDL ];
 
   # SDL_gfx.pc refers to sdl.pc and some SDL_gfx headers import SDL.h
   propagatedBuildInputs = [ SDL ];
 
+  env.SDL_CONFIG = lib.getExe' SDL.dev "sdl-config";
+
   configureFlags = [
     (lib.enableFeature false "mmx")
     (lib.enableFeature enableSdltest "sdltest")
