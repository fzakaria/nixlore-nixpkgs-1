From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rakarrack: fix ALSA plugins load path
Date: Sat, 08 Feb 2025 09:30:14 +0000
Message-ID: <380300.patch.6293f614787c@nixpkgs.nixlore.dev>
In-Reply-To: <380300@nixpkgs.nixlore.dev>
References: <380300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380300/commits/6293f614787c863a88a6f0ba8d38534383dbaeb1
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rakarrack/default.nix | 35 ++++++++++++++++---
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/rakarrack/default.nix b/pkgs/applications/audio/rakarrack/default.nix
index e78502eb23f7..a5e0ca3a1819 100644
--- a/pkgs/applications/audio/rakarrack/default.nix
+++ b/pkgs/applications/audio/rakarrack/default.nix
@@ -1,7 +1,21 @@
-{ lib, stdenv, fetchurl, alsa-lib, alsa-utils, fltk, libjack2, libXft,
-libXpm, libjpeg, libpng, libsamplerate, libsndfile, zlib }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib-with-plugins,
+  alsa-utils,
+  fltk,
+  libjack2,
+  libXft,
+  libXpm,
+  libjpeg,
+  libpng,
+  libsamplerate,
+  libsndfile,
+  zlib,
+}:
 
-stdenv.mkDerivation  rec {
+stdenv.mkDerivation rec {
   pname = "rakarrack";
   version = "0.6.1";
 
@@ -14,8 +28,19 @@ stdenv.mkDerivation  rec {
 
   patches = [ ./fltk-path.patch ];
 
-  buildInputs = [ alsa-lib alsa-utils fltk libjack2 libXft libXpm libjpeg
-    libpng libsamplerate libsndfile zlib ];
+  buildInputs = [
+    alsa-lib-with-plugins
+    alsa-utils
+    fltk
+    libjack2
+    libXft
+    libXpm
+    libjpeg
+    libpng
+    libsamplerate
+    libsndfile
+    zlib
+  ];
 
   meta = with lib; {
     description = "Multi-effects processor emulating a guitar effects pedalboard";
