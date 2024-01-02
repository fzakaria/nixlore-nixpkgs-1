From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rakarrack: fix ALSA plugins load path
Date: Tue, 02 Jan 2024 15:03:24 +0000
Message-ID: <278293.patch.db2fe5d4fc9d@nixpkgs.nixlore.dev>
In-Reply-To: <278293@nixpkgs.nixlore.dev>
References: <278293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278293/commits/db2fe5d4fc9d1a1920caddfa9b7762178d8b7f94
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rakarrack/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/rakarrack/default.nix b/pkgs/applications/audio/rakarrack/default.nix
index e78502eb23f7..7167df16abc8 100644
--- a/pkgs/applications/audio/rakarrack/default.nix
+++ b/pkgs/applications/audio/rakarrack/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, alsa-lib, alsa-utils, fltk, libjack2, libXft,
-libXpm, libjpeg, libpng, libsamplerate, libsndfile, zlib }:
+{ lib, stdenv, fetchurl, alsa-lib-with-plugins, alsa-utils, fltk, libjack2,
+libXft, libXpm, libjpeg, libpng, libsamplerate, libsndfile, zlib }:
 
 stdenv.mkDerivation  rec {
   pname = "rakarrack";
@@ -14,8 +14,8 @@ stdenv.mkDerivation  rec {
 
   patches = [ ./fltk-path.patch ];
 
-  buildInputs = [ alsa-lib alsa-utils fltk libjack2 libXft libXpm libjpeg
-    libpng libsamplerate libsndfile zlib ];
+  buildInputs = [ alsa-lib-with-plugins alsa-utils fltk libjack2 libXft libXpm
+    libjpeg libpng libsamplerate libsndfile zlib ];
 
   meta = with lib; {
     description = "Multi-effects processor emulating a guitar effects pedalboard";
