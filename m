From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-plugins: add libsamplerate and ffmpeg plugins
Date: Thu, 15 Feb 2024 00:08:32 +0000
Message-ID: <288916.patch.4dc89ac5b8c2@nixpkgs.nixlore.dev>
In-Reply-To: <288916@nixpkgs.nixlore.dev>
References: <288916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288916/commits/4dc89ac5b8c282c1ff544852dd77f6ea00c1e8c6
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-plugins/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index ababb767955b..1f92a1a8c407 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -1,4 +1,14 @@
-{ stdenv, fetchurl, lib, pkg-config, alsa-lib, libogg, libpulseaudio ? null, libjack2 ? null }:
+{ stdenv
+, fetchurl
+, lib
+, pkg-config
+, alsa-lib
+, libogg
+, libsamplerate
+, ffmpeg
+, libpulseaudio ? null
+, libjack2 ? null
+}:
 
 stdenv.mkDerivation rec {
   pname = "alsa-plugins";
@@ -13,7 +23,7 @@ stdenv.mkDerivation rec {
 
   # ToDo: a52, etc.?
   buildInputs =
-    [ alsa-lib libogg ]
+    [ alsa-lib libogg libsamplerate ffmpeg.dev ]
     ++ lib.optional (libpulseaudio != null) libpulseaudio
     ++ lib.optional (libjack2 != null) libjack2;
 
