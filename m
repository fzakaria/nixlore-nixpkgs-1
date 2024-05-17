From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] add back descriptions as first-class data entry
Date: Fri, 17 May 2024 12:01:18 +0000
Message-ID: <312432.patch.767516fa1d61@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/767516fa1d61e0b81c2c6158f907ec0f2343ddf7
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix |  1 +
 pkgs/development/libraries/ffmpeg/options.nix | 75 ++++++++++++++++++-
 2 files changed, 73 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 94ca2b27d14c..6f70724a8c11 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -451,6 +451,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   passthru.config = config;
+  passthru.options = eval.options;
   passthru.variants = variants;
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
index 47111d04cb22..8192065f341e 100644
--- a/pkgs/development/libraries/ffmpeg/options.nix
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -89,13 +89,25 @@ let
           Which prefix the configure enable flag has. Frequently `lib`.
         '';
       };
+
+      description = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        readOnly = true;
+      };
     };
   });
 
   mkFfmpegOption = name: default: lib.mkOption {
-    description = "Whether to enable ${name} in ffmpeg";
     type = ffmpegFlag;
     inherit default; # Default done via ffmpegFlag type
+    description =
+      let
+        additionalDescription = ": ${default.description}.";
+        hasDescription = default.description or null != null;
+      in
+        "Whether to enable ${name} in ffmpeg"
+        + (if hasDescription then additionalDescription else ".");
   };
 
   inherit (variants) headless small full;
@@ -113,7 +125,9 @@ let
      *  Licensing flags
      */
     gpl = { };
-    version3 = { };
+    version3 = {
+      description = "When {option}`gpl` is set this implies {option}`gplv3`. Otherwise the license is LGPLv3";
+    };
     gplv3 = {
       gate = enable.gpl && enable.version3;
       flags = [ ]; # internal
@@ -205,6 +219,7 @@ let
       variant = full;
       packages = { inherit libaom; };
       flagPrefix = "lib";
+      description = "AV1 reference encoder";
     };
     appkit = {
       gate = stdenv.isDarwin;
@@ -214,11 +229,13 @@ let
       variant = full;
       packages = { inherit libaribcaption; };
       flagPrefix = "lib";
+      description = "ARIB STD-B24 Caption Decoder/Renderer";
     };
     ass = {
       gate = stdenv.hostPlatform == stdenv.buildPlatform;
       packages = { inherit libass; };
       flagPrefix = "lib";
+      description = "(Advanced) SubStation Alpha subtitle rendering";
     };
     audiotoolbox = {
       gate = stdenv.isDarwin;
@@ -231,6 +248,7 @@ let
     avisynth = {
       variant = full;
       packages = { inherit avisynthplus; };
+      description = "AviSynth script processing";
     };
     bluray = {
       variant = full;
@@ -247,6 +265,7 @@ let
       variant = full;
       packages = { inherit libcaca; };
       flagPrefix = "lib";
+      description = "Textual display (ASCII art)";
     };
     celt = {
       variant = full;
@@ -256,6 +275,7 @@ let
     chromaprint = {
       variant = full;
       packages = { inherit chromaprint; };
+      description = "Audio fingerprinting";
     };
     codec2 = {
       variant = full;
@@ -279,12 +299,14 @@ let
     dav1d = {
       packages = { inherit dav1d; };
       flagPrefix = "lib";
+      description = "AV1 decoder (focused on speed and correctness)";
     };
     dc1394 = {
       gate = !stdenv.isDarwin;
       variant = full;
       packages = { inherit libdc1394 libraw1394; };
       flagPrefix = "lib";
+      description = "IIDC-1394 grabbing (ieee 1394/Firewire)";
     };
     drm = {
       gate = with stdenv; isLinux || isFreeBSD;
@@ -297,6 +319,7 @@ let
       version = "7";
       packages = { inherit libdvdnav; };
       flagPrefix = "lib";
+      description = "DVD demuxing";
     };
     dvdread = {
       gate = enable.gpl;
@@ -304,12 +327,14 @@ let
       version = "7";
       packages = { inherit libdvdread; };
       flagPrefix = "lib";
+      description = "DVD demuxing";
     };
     fdk-aac = {
       gate = with enable; !gpl || unfree;
       variant = full;
       packages = { inherit fdk_aac; };
       flagPrefix = "lib";
+      description = "Fraunhofer FDK AAC de/encoder";
     };
     nvcodec = {
       gate = with stdenv; !isDarwin && !isAarch32 && !hostPlatform.isRiscV && hostPlatform == buildPlatform;
@@ -320,34 +345,41 @@ let
           else nv-codec-headers;
       };
       flagPrefix = "ff";
+      description = "Dynamically linked Nvidia code";
     };
     flite = {
       variant = full;
       packages = { inherit flite; };
       flagPrefix = "lib";
+      description = "Voice synthesis";
     };
     fontconfig = {
       packages = { inherit fontconfig; };
       flags = [ "fontconfig" "libfontconfig" ];
+      description = "Font support for i.e. the drawtext filter";
     };
     freetype = {
       packages = { inherit freetype; };
       flagPrefix = "lib";
+      description = "Font support for i.e. the drawtext filter";
     };
     frei0r = {
       gate = enable.gpl;
       variant = full;
       packages = { inherit frei0r; };
+      description = "Frei0r video filtering";
     };
     fribidi = {
       variant = full;
       packages = { inherit fribidi; };
       flagPrefix = "lib";
+      description = "Font support for i.e. the drawtext filter";
     };
     gme = {
       variant = full;
       packages = { inherit game-music-emu; };
       flagPrefix = "lib";
+      description = "Game Music Emulator";
     };
     gnutls = { packages = { inherit gnutls; }; };
     gsm = {
@@ -359,6 +391,7 @@ let
       version = "6.1";
       packages = { inherit harfbuzz; };
       flagPrefix = "lib";
+      description = "Font support for i.e. the drawtext filter";
     };
     iconv = { packages = { inherit libiconv; }; }; # On Linux this should be in libc, do we really need it?
     jack = {
@@ -376,6 +409,7 @@ let
     ladspa = {
       variant = full;
       packages = { inherit ladspaH; };
+      description = "LADSPA audio filtering";
     };
     lzma = { packages = { inherit xz; }; };
     mfx = {
@@ -383,6 +417,7 @@ let
       variant = full;
       packages = { inherit intel-media-sdk; };
       flagPrefix = "lib";
+      description = "Hardware acceleration via intel-media-sdk/libmfx (incompatible with {option}`vpl`)";
     };
     modplug = {
       gate = !stdenv.isDarwin;
@@ -398,6 +433,7 @@ let
       variant = full;
       packages = { inherit libmysofa; };
       flagPrefix = "lib";
+      description = "HRTF support via SOFAlizer";
     };
     nvdec = {
       inherit (config.nvcodec) gate;
@@ -408,10 +444,12 @@ let
     ogg = {
       packages = { inherit libogg; };
       flags = [ ]; # There is no flag for OGG?!
+      description = "Ogg container used by vorbis & theora";
     };
     openal = {
       variant = full;
       packages = { inherit openal; };
+      description = "OpenAL 1.1 capture support";
     };
     opencl = {
       variant = full;
@@ -427,6 +465,7 @@ let
       gate = !stdenv.isDarwin;
       variant = full;
       packages = { inherit libGL libGLU; };
+      description = "OpenGL rendering";
     };
     openh264 = {
       variant = full;
@@ -442,6 +481,7 @@ let
       variant = full;
       packages = { inherit libopenmpt; };
       flagPrefix = "lib";
+      description = "Tracked music files decoder";
     };
     opus = {
       packages = { inherit libopus; };
@@ -458,29 +498,34 @@ let
           else libplacebo_5;
       };
       flagPrefix = "lib";
+      description = "libplacebo video processing library";
     };
     pulse = {
       gate = stdenv.isLinux;
       variant = small;
       packages = { inherit libpulseaudio; };
       flagPrefix = "lib";
+      description = "Pulseaudio input support";
     };
     qrencode = {
       variant = full;
       version = "7";
       packages = { inherit qrencode; };
       flagPrefix = "lib";
+      description = "QR encode generation";
     };
     quirc = {
       variant = full;
       version = "7";
       packages = { inherit quirc; };
       flagPrefix = "lib";
+      description = "QR decoding";
     };
     rav1e = {
       variant = full;
       packages = { inherit rav1e; };
       flagPrefix = "lib";
+      description = "AV1 encoder (focused on speed and safety)";
     };
     rtmp = {
       variant = full;
@@ -506,6 +551,7 @@ let
     soxr = {
       packages = { inherit soxr; };
       flagPrefix = "lib";
+      description = "Resampling via soxr";
     };
     speex = {
       packages = { inherit speex; };
@@ -514,10 +560,12 @@ let
     srt = {
       packages = { inherit srt; };
       flagPrefix = "lib";
+      description = "Secure Reliable Transport (SRT) protocol";
     };
     ssh = {
       packages = { inherit libssh; };
       flagPrefix = "lib";
+      description = "SFTP protocol";
     };
     svg = {
       variant = full;
@@ -528,11 +576,13 @@ let
       gate = !stdenv.isAarch64 && !stdenv.hostPlatform.isMinGW;
       packages = { inherit svt-av1; };
       flagPrefix = "lib";
+      description = "AV1 encoder/decoder (focused on speed and correctness)";
     };
     tensorflow = {
-      gate = false;
+      gate = false; # Increases closure size by ~390 MiB and is rather specialised purpose
       packages = { inherit libtensorflow; };
       flagPrefix = "lib";
+      description = "Tensorflow dnn backend support";
     };
     theora = {
       packages = { inherit libtheora; };
@@ -542,17 +592,20 @@ let
       gate = stdenv.isLinux;
       packages = { inherit libv4l; };
       flags = [ "libv4l2" "v4l2-m2m" ];
+      description = "Video 4 Linux";
     };
     vaapi = {
       gate = with stdenv; isLinux || isFreeBSD;
       packages = {
         libva = if variant == headless then libva-minimal else libva;
       };
+      description = "Vaapi hardware acceleration";
     };
     vdpau = {
       gate = !stdenv.hostPlatform.isMinGW;
       variant = small;
       packages = { inherit libvdpau; };
+      description = "Vdpau hardware acceleration";
     };
     videotoolbox = {
       gate = stdenv.isDarwin;
@@ -563,6 +616,7 @@ let
       variant = full;
       packages = { inherit vid-stab; };
       flagPrefix = "lib";
+      description = "Video stabilization";
     };
     vmaf = {
       gate = !stdenv.isAarch64;
@@ -570,6 +624,7 @@ let
       version = "5";
       packages = { inherit libvmaf; };
       flagPrefix = "lib";
+      description = "Netflix's VMAF (Video Multi-Method Assessment Fusion)";
     };
     vo-amrwbenc = {
       gate = enable.gplv3;
@@ -580,16 +635,21 @@ let
     vorbis = {
       packages = { inherit libvorbis; };
       flagPrefix = "lib";
+      description = "Vorbis de/encoding, native encoder exists"; # TODO shouldn't we be using it then?
     };
     vpl = {
+      # It is currently unclear whether this breaks support for old GPUs. See
+      # https://github.com/NixOS/nixpkgs/issues/303074
       gate = false;
       packages = { inherit libvpl; };
       flagPrefix = "lib";
+      description = "Hardware acceleration via intel libvpl (incompatible with {option}`mfx`)";
     };
     vpx = {
       gate = stdenv.buildPlatform == stdenv.hostPlatform;
       packages = { inherit libvpx; };
       flagPrefix = "lib";
+      description = "VP8 & VP9 de/encoding";
     };
     vulkan = {
       gate = !stdenv.isDarwin;
@@ -620,18 +680,22 @@ let
       gate = with enable; xcb-shape || xcb-shm || xcb-xfixes;
       packages = { inherit libxcb; };
       flagPrefix = "lib";
+      description = "X11 grabbing using XCB";
     };
     xcb-shape = {
       variant = full;
       flagPrefix = "lib";
+      description = "X11 grabbing shape rendering";
     };
     xcb-shm = {
       variant = full;
       flagPrefix = "lib";
+      description = "X11 grabbing shm communication";
     };
     xcb-xfixes = {
       variant = full;
       flagPrefix = "lib";
+      description = "X11 grabbing mouse rendering";
     };
     xevd = {
       gate = stdenv.hostPlatform.isx86;
@@ -639,6 +703,7 @@ let
       version = "7";
       packages = { inherit xevd; };
       flagPrefix = "lib";
+      description = "MPEG-5 EVC decoding";
     };
     xeve = {
       gate = stdenv.hostPlatform.isx86;
@@ -646,6 +711,7 @@ let
       version = "7";
       packages = { inherit xeve; };
       flagPrefix = "lib";
+      description = "MPEG-5 EVC encoding";
     };
     xlib = {
       variant = full;
@@ -655,11 +721,13 @@ let
       variant = full;
       packages = { inherit libxml2; };
       flagPrefix = "lib";
+      description = "libxml2 support, for IMF and DASH demuxers";
     };
     xvid = {
       gate = enable.gpl;
       packages = { inherit xvidcore; };
       flagPrefix = "lib";
+      description = "Xvid encoder, native encoder exists"; # TODO shouldn't we be using it then?
     };
     zimg = {
       packages = { inherit zimg; };
@@ -670,6 +738,7 @@ let
       variant = full;
       packages = { inherit zeromq4; };
       flagPrefix = "lib";
+      description = "Message passing";
     };
   };
 in
