From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shairport-sync: enable additional features
Date: Sat, 16 Nov 2024 09:31:26 +0000
Message-ID: <356418.patch.ab5a4213bcce@nixpkgs.nixlore.dev>
In-Reply-To: <356418@nixpkgs.nixlore.dev>
References: <356418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356418/commits/ab5a4213bccea17fbe710dafcf62a19265c20c8f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e18636696b972672baa680c938be52d00f5c1189)
---
 pkgs/by-name/sh/shairport-sync/package.nix | 26 +++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index f74813cd4608..7c0eec703ff7 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -18,19 +18,31 @@
 , libconfig
 , libpulseaudio
 , libjack2
+, libsndfile
+, libao
+, libsoundio
+, mosquitto
 , pipewire
 , soxr
+, alac
+, sndio
 , enableAirplay2 ? false
 , enableStdout ? true
 , enableAlsa ? true
+, enableSndio ? true
 , enablePulse ? true
 , enablePipe ? true
 , enablePipewire ? true
+, enableAo ? true
 , enableJack ? true
-, enableMetadata ? false
+, enableSoundio ? true
+, enableMetadata ? true
 , enableMpris ? stdenv.hostPlatform.isLinux
+, enableMqttClient ? true
 , enableDbus ? stdenv.hostPlatform.isLinux
 , enableSoxr ? true
+, enableAlac ? true
+, enableConvolution ? true
 , enableLibdaemon ? false
 }:
 
@@ -70,10 +82,16 @@ stdenv.mkDerivation rec {
   ]
   ++ optional enableLibdaemon libdaemon
   ++ optional enableAlsa alsa-lib
+  ++ optional enableSndio sndio
+  ++ optional enableMqttClient mosquitto
   ++ optional enablePulse libpulseaudio
   ++ optional enablePipewire pipewire
+  ++ optional enableAo libao
   ++ optional enableJack libjack2
+  ++ optional enableSoundio libsoundio
   ++ optional enableSoxr soxr
+  ++ optional enableAlac alac
+  ++ optional enableConvolution libsndfile
   ++ optionals enableAirplay2 [
     libplist
     libsodium
@@ -100,13 +118,19 @@ stdenv.mkDerivation rec {
   ++ optional enablePulse "--with-pa"
   ++ optional enablePipewire "--with-pw"
   ++ optional enableAlsa "--with-alsa"
+  ++ optional enableSndio "--with-sndio"
+  ++ optional enableAo "--with-ao"
   ++ optional enableJack "--with-jack"
+  ++ optional enableSoundio "--with-soundio"
   ++ optional enableStdout "--with-stdout"
   ++ optional enablePipe "--with-pipe"
   ++ optional enableSoxr "--with-soxr"
+  ++ optional enableAlac "--with-apple-alac"
+  ++ optional enableConvolution "--with-convolution"
   ++ optional enableDbus "--with-dbus-interface"
   ++ optional enableMetadata "--with-metadata"
   ++ optional enableMpris "--with-mpris-interface"
+  ++ optional enableMqttClient "--with-mqtt-client"
   ++ optional enableLibdaemon "--with-libdaemon"
   ++ optional enableAirplay2 "--with-airplay-2";
 
