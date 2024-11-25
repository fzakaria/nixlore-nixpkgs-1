From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmmp: add libxmp and libsidplayfp to buildInputs
Date: Mon, 25 Nov 2024 19:11:47 +0000
Message-ID: <359081.patch.1b75218bb993@nixpkgs.nixlore.dev>
In-Reply-To: <359081@nixpkgs.nixlore.dev>
References: <359081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359081/commits/1b75218bb993b480de1e6ffaad65036c2df1af15
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support support more input formats, like .mod, .xm, .it, .s3m,
.sid.

Fixes https://github.com/NixOS/nixpkgs/issues/358922.
---
 pkgs/applications/audio/qmmp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/qmmp/default.nix b/pkgs/applications/audio/qmmp/default.nix
index af7abcef17db..1496efd886ca 100644
--- a/pkgs/applications/audio/qmmp/default.nix
+++ b/pkgs/applications/audio/qmmp/default.nix
@@ -5,7 +5,7 @@
 # input plugins
 , libmad, taglib, libvorbis, libogg, flac, libmpcdec, libmodplug, libsndfile
 , libcdio, cdparanoia, libcddb, faad2, ffmpeg, wildmidi, libbs2b, game-music-emu
-, libarchive, opusfile, soxr, wavpack
+, libarchive, opusfile, soxr, wavpack, libxmp, libsidplayfp
 # output plugins
 , alsa-lib, libpulseaudio, pipewire, libjack2
 # effect plugins
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
       # input plugins
       libmad taglib libvorbis libogg flac libmpcdec libmodplug libsndfile
       libcdio cdparanoia libcddb faad2 ffmpeg wildmidi libbs2b game-music-emu
-      libarchive opusfile soxr wavpack
+      libarchive opusfile soxr wavpack libxmp libsidplayfp
       # output plugins
       alsa-lib libpulseaudio pipewire libjack2
       # effect plugins
