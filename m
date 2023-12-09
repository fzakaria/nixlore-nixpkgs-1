From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rakarrack: fix ALSA plugins load path
Date: Sat, 09 Dec 2023 18:47:04 +0000
Message-ID: <273181.patch.962c0d90763e@nixpkgs.nixlore.dev>
In-Reply-To: <273181@nixpkgs.nixlore.dev>
References: <273181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273181/commits/962c0d90763ee3820977e3e649a2954f35a4748a
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rakarrack/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/rakarrack/default.nix b/pkgs/applications/audio/rakarrack/default.nix
index e78502eb23f7..abc5961f04e8 100644
--- a/pkgs/applications/audio/rakarrack/default.nix
+++ b/pkgs/applications/audio/rakarrack/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, alsa-lib, alsa-utils, fltk, libjack2, libXft,
-libXpm, libjpeg, libpng, libsamplerate, libsndfile, zlib }:
+{ lib, stdenv, fetchurl, alsa-lib, alsa-plugins, alsa-utils, fltk, libjack2,
+libXft, libXpm, libjpeg, libpng, libsamplerate, libsndfile, makeWrapper, zlib }:
 
 stdenv.mkDerivation  rec {
   pname = "rakarrack";
@@ -17,6 +17,13 @@ stdenv.mkDerivation  rec {
   buildInputs = [ alsa-lib alsa-utils fltk libjack2 libXft libXpm libjpeg
     libpng libsamplerate libsndfile zlib ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/rakarrack \
+      --set-default ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib
+  '';
+
   meta = with lib; {
     description = "Multi-effects processor emulating a guitar effects pedalboard";
     homepage = "https://rakarrack.sourceforge.net";
