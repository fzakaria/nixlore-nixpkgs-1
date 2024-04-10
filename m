From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mplayer: unstable-2022-02-03 -> 1.5
Date: Wed, 10 Apr 2024 06:04:09 +0000
Message-ID: <303030.patch.7590cd7c82a8@nixpkgs.nixlore.dev>
In-Reply-To: <303030@nixpkgs.nixlore.dev>
References: <303030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303030/commits/7590cd7c82a893463e1ddad9dbba4e2a4bf6321a
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mplayer/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index 0fbfefa27198..ff5bcdfc21d4 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -1,4 +1,4 @@
-{ config, lib, stdenv, fetchurl, fetchsvn, pkg-config, freetype, yasm, ffmpeg_4
+{ config, lib, stdenv, fetchurl, pkg-config, freetype, yasm, ffmpeg_4
 , aalibSupport ? true, aalib
 , fontconfigSupport ? true, fontconfig, freefont_ttf
 , fribidiSupport ? true, fribidi
@@ -37,7 +37,7 @@ let
 
   codecs_src =
     let
-      dir = "http://www.mplayerhq.hu/MPlayer/releases/codecs/";
+      dir = "https://mplayerhq.hu/MPlayer/releases/codecs/";
       version = "20071007";
     in
     if stdenv.hostPlatform.system == "i686-linux" then fetchurl {
@@ -70,12 +70,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "mplayer";
-  version = "unstable-2022-02-03";
+  version = "1.5";
 
-  src = fetchsvn {
-    url = "svn://svn.mplayerhq.hu/mplayer/trunk";
-    rev = "38331";
-    sha256 = "1vpic8i6zvg0zsy50vhm45ysqag561bpn9jycfbvvwl9ji7l55zi";
+  src = fetchurl {
+    url = "https://mplayerhq.hu/MPlayer/releases/MPlayer-${version}.tar.xz";
+    hash = "sha256-ZQzVW7PLRMmznONtrEiEKFWXmcXxjRbZjtsrclbLv4U=";
   };
 
   prePatch = ''
@@ -203,7 +202,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A movie player that supports many video formats";
-    homepage = "http://mplayerhq.hu";
+    homepage = "https://mplayerhq.hu";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ eelco ];
     platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "aarch64-linux" ];
