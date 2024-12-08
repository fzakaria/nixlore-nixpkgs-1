From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] gltron: fix cross build
Date: Sun, 08 Dec 2024 17:48:20 +0000
Message-ID: <363303.patch.8048791309cf@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/8048791309cf4670bedab8e70136d1f276c76b63
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gltron/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/gltron/package.nix b/pkgs/by-name/gl/gltron/package.nix
index 7ea01f14b729..1ceebc33f76a 100644
--- a/pkgs/by-name/gl/gltron/package.nix
+++ b/pkgs/by-name/gl/gltron/package.nix
@@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
   # The build fails, unless we disable the default -Wall -Werror
   configureFlags = [ "--disable-warn" ];
 
+  makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
+
+  env.SDL_CONFIG = lib.getExe' SDL.dev "sdl-config";
+
   buildInputs = [
     SDL
     libGLU
@@ -50,6 +54,7 @@ stdenv.mkDerivation rec {
     SDL_sound
   ];
 
+  strictDeps = true;
   enableParallelBuilding = true;
 
   meta = {
