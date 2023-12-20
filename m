From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-chickadee: init at 0.10.0
Date: Wed, 20 Dec 2023 00:00:32 +0000
Message-ID: <275493.r1789871445@nixpkgs.nixlore.dev>
In-Reply-To: <275493@nixpkgs.nixlore.dev>
References: <275493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275493#pullrequestreview-1789871445
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, Thank you for your contribution! When trying to run the program it erros with:
![image](https://github.com/NixOS/nixpkgs/assets/80165193/59253279-e55e-4254-8ee1-b5b7a52bc6a0)

I also reviewd your code which mostly looks good, there is some formatting mistakes but I don't want to annoy you with too many nitpicks so I just wrote a patch:
```patch
From 5bab52487a4c0da1c3ba7493d52a2e6215cf0037 Mon Sep 17 00:00:00 2001
From: "Janik H." <janik@aq0.de>
Date: Wed, 20 Dec 2023 00:55:47 +0100
Subject: [PATCH] guile-chickadee: patch formatting

---
 pkgs/by-name/gu/guile-chickadee/package.nix | 39 ++++++++++-----------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gu/guile-chickadee/package.nix b/pkgs/by-name/gu/guile-chickadee/package.nix
index 32861ac6b234..acf58f5b8a6a 100644
--- a/pkgs/by-name/gu/guile-chickadee/package.nix
+++ b/pkgs/by-name/gu/guile-chickadee/package.nix
@@ -1,20 +1,19 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  guile,
-  pkg-config,
-  texinfo,
-  freetype,
-  libjpeg_turbo,
-  libpng,
-  libvorbis,
-  mpg123,
-  openal,
-  readline,
-  guile-opengl,
-  guile-sdl2,
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, guile
+, pkg-config
+, texinfo
+, freetype
+, libjpeg_turbo
+, libpng
+, libvorbis
+, mpg123
+, openal
+, readline
+, guile-opengl
+, guile-sdl2
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-chickadee";
@@ -22,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://files.dthompson.us/chickadee/chickadee-${finalAttrs.version}.tar.gz";
-    sha256 = "0x8g0bsvir2z3876ynslfgnmfr5p92ic4666v73526lswnv56bqk";
+    hash = "sha256-Ey9TtuWaGlHG2cYYwqJIt2RX7XNUW28OGl/kuPUCD3U=";
   };
 
   strictDeps = true;
@@ -50,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     guile-sdl2
   ];
 
-  makeFlags = ["GUILE_AUTO_COMPILE=0"];
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
   postInstall = ''
     wrapProgram $out/bin/chickadee \
@@ -62,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Game development toolkit for Guile Scheme with SDL2 and OpenGL";
     homepage = "https://dthompson.us/projects/chickadee.html";
     license = licenses.asl20;
-    maintainers = with maintainers; [chito];
+    maintainers = with maintainers; [ chito ];
     mainProgram = "chickadee";
     platforms = guile.meta.platforms;
   };
-- 
2.42.0

```
Please apply it and squash it into the guile-chickadee: init at 0.10.0 commit. (we want to squash the commit since nixpkgs is trying to have a atomic git history)
