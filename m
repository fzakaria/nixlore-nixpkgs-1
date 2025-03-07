From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nextcloud31Packages.apps.recognize: use headless ffmpeg to avoid GUI dependencies like SDL2
Date: Fri, 07 Mar 2025 16:57:37 +0000
Message-ID: <387961.patch.10d71f4b8c18@nixpkgs.nixlore.dev>
In-Reply-To: <387961@nixpkgs.nixlore.dev>
References: <387961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387961/commits/10d71f4b8c18989af9155354b6ae664e762b64eb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my system this makes a bigger difference:

SDL: 1.2.15 → ∅, -525.4 KiB
SDL2: 2.32.0 → ∅, -2793.7 KiB
audiofile: 0.3.6 → ∅, -286.9 KiB
cdparanoia-III: 10.2 → ∅, -368.8 KiB
fdk-aac: 2.0.3 → ∅, -1527.4 KiB
ffado: 2.4.9 → ∅, -3204.7 KiB
ffmpeg: 7.1 → ∅, -29755.5 KiB
glibmm: 2.66.7 → ∅, -4329.7 KiB
glu: 9.0.3 → ∅, -1537.2 KiB
graphene: 1.10.8 → ∅, -182.5 KiB
gst-plugins-base: 1.24.10 → ∅, -8911.9 KiB
gstreamer: 1.24.10 → ∅, -6037.6 KiB
gtk+3: 3.24.48 → ∅, -42596.5 KiB
iso-codes: 4.17.0 → ∅, -21020.6 KiB
ldacBT: 2.0.2.3 → ∅, -88.7 KiB
libXScrnSaver: 1.2.4 → ∅, -32.6 KiB
libXcursor: 1.2.3 → ∅, -78.8 KiB
libXinerama: 1.1.5 → ∅, -21.9 KiB
libXv: 1.0.13 → ∅, -31.7 KiB
libXxf86vm: 1.1.6 → ∅, -40.8 KiB
libao: 1.2.2 → ∅, -123.4 KiB
libavc1394: 0.5.4 → ∅, -141.2 KiB
libcamera: 0.4.0 → ∅, -5717.9 KiB
libcanberra: 0.30 → ∅, -259.0 KiB
libconfig: 1.7.3 → ∅, -382.5 KiB
libdecor: 0.2.2 → ∅, -206.7 KiB
libepoxy: 1.5.10 → ∅, -1788.1 KiB
libfreeaptx: 0.1.1 → ∅, -55.4 KiB
libiec61883: 1.2.0 → ∅, -146.8 KiB
liblc3: 1.1.2 → ∅, -171.1 KiB
libmad: 0.15.1b → ∅, -142.5 KiB
libmysofa: 1.3.3 → ∅, -1360.4 KiB
libraw1394: 2.1.2 → ∅, -196.0 KiB
libsigc++: 2.12.1 → ∅, -42.0 KiB
libsoup: 3.6.4 → ∅, -1168.6 KiB
libva: 2.22.0 → ∅, -349.5 KiB
libvdpau: 1.5 → ∅, -105.3 KiB
libvisual: 0.4.2 → ∅, -434.2 KiB
libxml++: 3.0.1 → ∅, -304.3 KiB
lilv: 0.24.24 → ∅, -369.1 KiB
lttng-ust: 2.13.8 → ∅, -1533.8 KiB
openfec: 1.4.2.11 → ∅, -204.4 KiB
opusfile: 0.12 → ∅, -120.6 KiB
orc: 0.4.40 → ∅, -876.3 KiB
pipewire: 1.2.7 → ∅, -13093.0 KiB
roc-toolkit: 0.4.0 → ∅, -7991.7 KiB
sbc: 2.0 → ∅, -268.4 KiB
serd: 0.32.4 → ∅, -141.0 KiB
sord: 0.16.18 → ∅, -99.1 KiB
sox: unstable-2021-05-09 → ∅, -700.4 KiB
sratom: 0.6.18 → ∅, -47.2 KiB
tinysparql: 3.8.2 → ∅, -4706.8 KiB
tremor: unstable-2018-03-16 → ∅, -132.7 KiB
wavpack: 5.8.1 → ∅, -526.3 KiB
webrtc-audio-processing: 1.3 → ∅, -1708.2 KiB
zix: 0.4.2 → ∅, -138.2 KiB
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index bd893365509d..53d2adefe029 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -7,7 +7,7 @@
   node-gyp,
   python3,
   util-linux,
-  ffmpeg,
+  ffmpeg-headless,
 
   # Current derivation only supports linux-x86_64 (contributions welcome, without libTensorflow builtin webassembly can be used)
   useLibTensorflow ? stdenv.isx86_64 && stdenv.isLinux,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     # Skip trying to install it... (less warnings in the log)
     sed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php
 
-    ln -s ${lib.getExe ffmpeg} recognize/node_modules/ffmpeg-static/ffmpeg
+    ln -s ${lib.getExe ffmpeg-headless} recognize/node_modules/ffmpeg-static/ffmpeg
   '';
 
   nativeBuildInputs = lib.optionals useLibTensorflow [
