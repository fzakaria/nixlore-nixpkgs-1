From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] audacious-plugins: format with nixfmt-rfc-style
Date: Mon, 25 Nov 2024 17:31:17 +0000
Message-ID: <359063.patch.d8a95443b41b@nixpkgs.nixlore.dev>
In-Reply-To: <359063@nixpkgs.nixlore.dev>
References: <359063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359063/commits/d8a95443b41b614e655a15a3bec641cca83932bb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/audacious/plugins.nix | 93 ++++++++++---------
 1 file changed, 48 insertions(+), 45 deletions(-)

diff --git a/pkgs/applications/audio/audacious/plugins.nix b/pkgs/applications/audio/audacious/plugins.nix
index 65286b33d593..3012ac0d4f60 100644
--- a/pkgs/applications/audio/audacious/plugins.nix
+++ b/pkgs/applications/audio/audacious/plugins.nix
@@ -1,47 +1,48 @@
-{ stdenv
-, fetchFromGitHub
-, alsa-lib
-, audacious-bare
-, curl
-, faad2
-, ffmpeg
-, flac
-, fluidsynth
-, gdk-pixbuf
-, lame
-, libbs2b
-, libcddb
-, libcdio
-, libcdio-paranoia
-, libcue
-, libjack2
-, libmad
-, libmms
-, libmodplug
-, libmowgli
-, libnotify
-, libogg
-, libopenmpt
-, libpulseaudio
-, libsamplerate
-, libsidplayfp
-, libsndfile
-, libvorbis
-, libxml2
-, lirc
-, meson
-, mpg123
-, neon
-, ninja
-, pkg-config
-, opusfile
-, pipewire
-, qtbase
-, qtmultimedia
-, qtwayland
-, soxr
-, vgmstream
-, wavpack
+{
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  audacious-bare,
+  curl,
+  faad2,
+  ffmpeg,
+  flac,
+  fluidsynth,
+  gdk-pixbuf,
+  lame,
+  libbs2b,
+  libcddb,
+  libcdio,
+  libcdio-paranoia,
+  libcue,
+  libjack2,
+  libmad,
+  libmms,
+  libmodplug,
+  libmowgli,
+  libnotify,
+  libogg,
+  libopenmpt,
+  libpulseaudio,
+  libsamplerate,
+  libsidplayfp,
+  libsndfile,
+  libvorbis,
+  libxml2,
+  lirc,
+  meson,
+  mpg123,
+  neon,
+  ninja,
+  pkg-config,
+  opusfile,
+  pipewire,
+  qtbase,
+  qtmultimedia,
+  qtwayland,
+  soxr,
+  vgmstream,
+  wavpack,
 }:
 
 stdenv.mkDerivation rec {
@@ -111,7 +112,9 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   postInstall = ''
-    ln -s ${vgmstream.override { buildAudaciousPlugin = true; }}/lib/audacious/Input/* $out/lib/audacious/Input
+    ln -s ${
+      vgmstream.override { buildAudaciousPlugin = true; }
+    }/lib/audacious/Input/* $out/lib/audacious/Input
   '';
 
   meta = audacious-bare.meta // {
