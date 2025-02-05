From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinball: 0.3.20201218 -> 0.3.20201218-unstable-2024-11-14
Date: Wed, 05 Feb 2025 21:52:13 +0000
Message-ID: <379704.patch.02d6fd212f2e@nixpkgs.nixlore.dev>
In-Reply-To: <379704@nixpkgs.nixlore.dev>
References: <379704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379704/commits/02d6fd212f2e842989a9787e0e5895c821c5d9e9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build, and uses modern SDL.  Source repo and homepage are
updated to GitHub repo linked from the old Sourceforge one.
---
 pkgs/by-name/pi/pinball/package.nix | 36 ++++++++++++++---------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pi/pinball/package.nix b/pkgs/by-name/pi/pinball/package.nix
index 67f35ab0b1e3..125406ee9f9f 100644
--- a/pkgs/by-name/pi/pinball/package.nix
+++ b/pkgs/by-name/pi/pinball/package.nix
@@ -1,23 +1,26 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoreconfHook,
   pkg-config,
   libglvnd,
-  SDL,
-  SDL_image,
-  SDL_mixer,
+  libtool,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
   xorg,
 }:
 
 stdenv.mkDerivation rec {
   pname = "pinball";
-  version = "0.3.20201218";
+  version = "0.3.20201218-unstable-2024-11-14";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/pinball/pinball-${version}.tar.gz";
-    sha256 = "0vacypp3ksq1hs6hxpypx7nrfkprbl4ksfywcncckwrh4qcir631";
+  src = fetchFromGitHub {
+    owner = "adoptware";
+    repo = "pinball";
+    rev = "7f6887d8912340c0eee7f96b4c4bb84c8d889246";
+    hash = "sha256-8wuux7eC0OkgL/m20eyRGRrAF1lBGAbd7Gmid9cNPto=";
   };
 
   postPatch = ''
@@ -30,26 +33,23 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libglvnd
-    SDL
-    SDL_image
-    SDL_mixer
+    libtool
+    SDL2
+    SDL2_image
+    SDL2_mixer
     xorg.libSM
   ];
   strictDeps = true;
 
-  configureFlags = [
-    "--with-sdl-prefix=${lib.getDev SDL}"
-  ];
-
   env.NIX_CFLAGS_COMPILE = toString [
-    "-I${lib.getDev SDL_image}/include/SDL"
-    "-I${lib.getDev SDL_mixer}/include/SDL"
+    "-I${lib.getDev SDL2_image}/include/SDL2"
+    "-I${lib.getDev SDL2_mixer}/include/SDL2"
   ];
 
   enableParallelBuilding = true;
 
   meta = with lib; {
-    homepage = "https://purl.org/rzr/pinball";
+    homepage = "https://github.com/adoptware/pinball";
     description = "Emilia Pinball simulator";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ qyliss ];
