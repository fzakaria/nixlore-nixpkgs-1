From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] harvid: format with `nixfmt-rfc-style`
Date: Thu, 01 Aug 2024 17:05:58 +0000
Message-ID: <331558.patch.6640228da685@nixpkgs.nixlore.dev>
In-Reply-To: <331558@nixpkgs.nixlore.dev>
References: <331558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331558/commits/6640228da685dc1973b931e34602e8bb229b2462
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harvid/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/harvid/package.nix b/pkgs/by-name/ha/harvid/package.nix
index 2860e5f22280..3d0879b15d81 100644
--- a/pkgs/by-name/ha/harvid/package.nix
+++ b/pkgs/by-name/ha/harvid/package.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, ffmpeg_4, libjpeg, libpng, pkg-config }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  ffmpeg_4,
+  libjpeg,
+  libpng,
+  pkg-config,
+}:
 
 stdenv.mkDerivation rec {
   pname = "harvid";
@@ -23,9 +32,16 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ ffmpeg_4 libjpeg libpng ];
+  buildInputs = [
+    ffmpeg_4
+    libjpeg
+    libpng
+  ];
 
-  makeFlags = [ "DESTDIR=$(out)" "libdir=\"/lib\"" ];
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "libdir=\"/lib\""
+  ];
 
   postInstall = ''
     mkdir -p $out/bin
@@ -35,8 +51,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description =
-      "Decodes still images from movie files and serves them via HTTP";
+    description = "Decodes still images from movie files and serves them via HTTP";
     longDescription = ''
       harvid's intended use-case is to efficiently provide frame-accurate data
       and act as second level cache for rendering the video-timeline in Ardour,
