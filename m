From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] port configureFlags
Date: Fri, 17 May 2024 12:01:14 +0000
Message-ID: <312432.patch.698eafe304a9@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/698eafe304a9ec9a679d9a25a302a554ffdce09f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 128 +-------------
 pkgs/development/libraries/ffmpeg/options.nix | 163 +++++++++++++++---
 2 files changed, 146 insertions(+), 145 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 33ed8e974b96..c60913eb7bc5 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -544,128 +544,6 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ optionals withDoc [
     "--docdir=${placeholder "doc"}/share/doc/ffmpeg"
   ] ++ [
-    /*
-     *  External libraries
-     */
-    (enableFeature features.alsa.enable "alsa")
-    (enableFeature features.aom.enable "libaom")
-    (enableFeature withAppKit "appkit")
-  ] ++ optionals (versionAtLeast version "6.1") [
-    (enableFeature withAribcaption "libaribcaption")
-  ] ++ [
-    (enableFeature withAss "libass")
-    (enableFeature withAudioToolbox "audiotoolbox")
-    (enableFeature withAvFoundation "avfoundation")
-    (enableFeature withAvisynth "avisynth")
-    (enableFeature withBluray "libbluray")
-    (enableFeature withBs2b "libbs2b")
-    (enableFeature withBzlib "bzlib")
-    (enableFeature withCaca "libcaca")
-    (enableFeature withCelt "libcelt")
-    (enableFeature withChromaprint "chromaprint")
-    (enableFeature withCodec2 "libcodec2")
-    (enableFeature withCoreImage "coreimage")
-    (enableFeature withCuda "cuda")
-    (enableFeature withCudaLLVM "cuda-llvm")
-    (enableFeature withCuvid "cuvid")
-    (enableFeature withDav1d "libdav1d")
-    (enableFeature withDc1394 "libdc1394")
-    (enableFeature withDrm "libdrm")
-  ] ++ optionals (versionAtLeast version "7") [
-    (enableFeature withDvdnav "libdvdnav")
-    (enableFeature withDvdread "libdvdread")
-  ] ++ [
-    (enableFeature withFdkAac "libfdk-aac")
-    (enableFeature withNvcodec "ffnvcodec")
-    (enableFeature withFlite "libflite")
-    (enableFeature withFontconfig "fontconfig")
-    (enableFeature withFontconfig "libfontconfig")
-    (enableFeature withFreetype "libfreetype")
-    (enableFeature withFrei0r "frei0r")
-    (enableFeature withFribidi "libfribidi")
-    (enableFeature withGme "libgme")
-    (enableFeature withGnutls "gnutls")
-    (enableFeature withGsm "libgsm")
-  ] ++ optionals (versionAtLeast version "6.1") [
-    (enableFeature withHarfbuzz "libharfbuzz")
-  ] ++ [
-    (enableFeature withIconv "iconv")
-    (enableFeature withJack "libjack")
-  ] ++ optionals (versionAtLeast finalAttrs.version "5.0") [
-    (enableFeature withJxl "libjxl")
-  ] ++ [
-    (enableFeature withLadspa "ladspa")
-    (enableFeature withLzma "lzma")
-    (enableFeature withMfx "libmfx")
-    (enableFeature withModplug "libmodplug")
-    (enableFeature withMp3lame "libmp3lame")
-    (enableFeature withMysofa "libmysofa")
-    (enableFeature withNvdec "nvdec")
-    (enableFeature withNvenc "nvenc")
-    (enableFeature withOpenal "openal")
-    (enableFeature withOpencl "opencl")
-    (enableFeature withOpencoreAmrnb "libopencore-amrnb")
-    (enableFeature withOpencoreAmrwb "libopencore-amrwb")
-    (enableFeature withOpengl "opengl")
-    (enableFeature withOpenh264 "libopenh264")
-    (enableFeature withOpenjpeg "libopenjpeg")
-    (enableFeature withOpenmpt "libopenmpt")
-    (enableFeature withOpus "libopus")
-  ] ++ optionals (versionAtLeast version "5.0") [
-    (enableFeature withPlacebo "libplacebo")
-  ] ++ [
-    (enableFeature withPulse "libpulse")
-  ] ++ optionals (versionAtLeast version "7") [
-    (enableFeature withQrencode "libqrencode")
-    (enableFeature withQuirc "libquirc")
-  ] ++ [
-    (enableFeature withRav1e "librav1e")
-    (enableFeature withRtmp "librtmp")
-    (enableFeature withSamba "libsmbclient")
-    (enableFeature withSdl2 "sdl2")
-  ] ++ optionals (versionAtLeast version "5.0") [
-    (enableFeature withShaderc "libshaderc")
-  ] ++ [
-    (enableFeature withSoxr "libsoxr")
-    (enableFeature withSpeex "libspeex")
-    (enableFeature withSrt "libsrt")
-    (enableFeature withSsh "libssh")
-    (enableFeature withSvg "librsvg")
-    (enableFeature withSvtav1 "libsvtav1")
-    (enableFeature withTensorflow "libtensorflow")
-    (enableFeature withTheora "libtheora")
-    (enableFeature withV4l2 "libv4l2")
-    (enableFeature withV4l2M2m "v4l2-m2m")
-    (enableFeature withVaapi "vaapi")
-    (enableFeature withVdpau "vdpau")
-  ] ++ optionals (versionAtLeast version "6.0")  [
-    (enableFeature withVpl "libvpl")
-  ] ++ [
-    (enableFeature withVideoToolbox "videotoolbox")
-    (enableFeature withVidStab "libvidstab") # Actual min. version 2.0
-    (enableFeature withVmaf "libvmaf")
-    (enableFeature withVoAmrwbenc "libvo-amrwbenc")
-    (enableFeature withVorbis "libvorbis")
-    (enableFeature withVpx "libvpx")
-    (enableFeature withVulkan "vulkan")
-    (enableFeature withWebp "libwebp")
-    (enableFeature withX264 "libx264")
-    (enableFeature withX265 "libx265")
-    (enableFeature withXavs "libxavs")
-    (enableFeature withXcb "libxcb")
-    (enableFeature withXcbShape "libxcb-shape")
-    (enableFeature withXcbShm "libxcb-shm")
-    (enableFeature withXcbxfixes "libxcb-xfixes")
-  ] ++ optionals (versionAtLeast version "7")  [
-    (enableFeature withXevd "libxevd")
-    (enableFeature withXeve "libxeve")
-  ] ++ [
-    (enableFeature withXlib "xlib")
-    (enableFeature withXml2 "libxml2")
-    (enableFeature withXvid "libxvid")
-    (enableFeature withZimg "libzimg")
-    (enableFeature withZlib "zlib")
-    (enableFeature withZmq "libzmq")
     /*
      * Developer flags
      */
@@ -680,7 +558,11 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ optionals stdenv.cc.isClang [
     "--cc=clang"
     "--cxx=clang++"
-  ];
+  ] ++ lib.pipe eval.config.features [
+    (lib.filterAttrs (n: v: lib.versionAtLeast version v.version))
+    (lib.mapAttrsToList (n: feature: (map (lib.enableFeature feature.enable) feature.flags)))
+    lib.flatten
+  ]);
 
   # ffmpeg embeds the configureFlags verbatim in its binaries and because we
   # configure binary, include, library dir etc., this causes references in
diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
index 2e847ac97bce..323e45552469 100644
--- a/pkgs/development/libraries/ffmpeg/options.nix
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -19,7 +19,7 @@ let
         headless = variant == variants.headless || small;
       };
     in checks.${v} or false;
-  ffmpegFlag = lib.types.submodule ({ config, ... }: {
+  ffmpegFlag = lib.types.submodule ({ config, name, ... }: {
     options = {
       enable = lib.mkEnableOption "Whether to enable this feature." // lib.mkOption {
         # TODO this works but doesn't allow for convenient overrides yet. You
@@ -53,6 +53,22 @@ let
           this to disable certain features on certain platforms by default.
         '';
       };
+
+      flags = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ (config.flagPrefix + name) ];
+        description = ''
+          Flags to be passed to the configure script for this feature.
+        '';
+      };
+
+      flagPrefix = lib.mkOption {
+        default = "";
+        example = "lib";
+        description = ''
+          Which prefix the configure enable flag has. Frequently `lib`.
+        '';
+      };
     };
   });
 
@@ -74,6 +90,7 @@ let
     aom = {
       variant = full;
       packages = { inherit libaom; };
+      flagPrefix = "lib";
     };
     appkit = {
       gate = stdenv.isDarwin;
@@ -82,10 +99,12 @@ let
     aribcaption = {
       variant = full;
       packages = { inherit libaribcaption; };
+      flagPrefix = "lib";
     };
     ass = {
       gate = stdenv.hostPlatform == stdenv.buildPlatform;
       packages = { inherit libass; };
+      flagPrefix = "lib";
     };
     audiotoolbox = {
       gate = stdenv.isDarwin;
@@ -102,19 +121,23 @@ let
     bluray = {
       variant = full;
       packages = { inherit libbluray; };
+      flagPrefix = "lib";
     };
     bs2b = {
       variant = full;
       packages = { inherit libbs2b; };
+      flagPrefix = "lib";
     };
     bzlib = { packages = { inherit bzip2; }; };
     caca = {
       variant = full;
       packages = { inherit libcaca; };
+      flagPrefix = "lib";
     };
     celt = {
       variant = full;
       packages = { inherit celt; };
+      flagPrefix = "lib";
     };
     chromaprint = {
       variant = full;
@@ -123,6 +146,7 @@ let
     codec2 = {
       variant = full;
       packages = { inherit codec2; };
+      flagPrefix = "lib";
     };
     coreimage = {
       gate = stdenv.isDarwin;
@@ -132,38 +156,46 @@ let
       inherit (config.nvcodec) gate;
       variant = full;
     };
-    cudallvm = {
+    cuda-llvm = {
       variant = full;
     };
     cuvid = {
       inherit (config.nvcodec) gate;
     };
-    dav1d = { packages = { inherit dav1d; }; };
+    dav1d = {
+      packages = { inherit dav1d; };
+      flagPrefix = "lib";
+    };
     dc1394 = {
       gate = !stdenv.isDarwin;
       variant = full;
       packages = { inherit libdc1394 libraw1394; };
+      flagPrefix = "lib";
     };
     drm = {
       gate = with stdenv; isLinux || isFreeBSD;
       packages = { inherit libdrm; };
+      flagPrefix = "lib";
     };
     dvdnav = {
       gate = config.gpl;
       variant = full;
       version = "7";
       packages = { inherit libdvdnav; };
+      flagPrefix = "lib";
     };
     dvdread = {
       gate = config.gpl;
       variant = full;
       version = "7";
       packages = { inherit libdvdread; };
+      flagPrefix = "lib";
     };
-    fdkaac = {
+    fdk-aac = {
       gate = with config; !gpl || unfree;
       variant = full;
       packages = { inherit fdk_aac; };
+      flagPrefix = "lib";
     };
     nvcodec = {
       gate = with stdenv; !isDarwin && !isAarch32 && !hostPlatform.isRiscV && hostPlatform == buildPlatform;
@@ -173,13 +205,21 @@ let
           then nv-codec-headers-12
           else nv-codec-headers;
       };
+      flagPrefix = "ff";
     };
     flite = {
       variant = full;
       packages = { inherit flite; };
+      flagPrefix = "lib";
+    };
+    fontconfig = {
+      packages = { inherit fontconfig; };
+      flags = [ "fontconfig" "libfontconfig" ];
+    };
+    freetype = {
+      packages = { inherit freetype; };
+      flagPrefix = "lib";
     };
-    fontconfig = { packages = { inherit fontconfig; }; };
-    freetype = { packages = { inherit freetype; }; };
     frei0r = {
       gate = config.gpl;
       variant = full;
@@ -188,30 +228,36 @@ let
     fribidi = {
       variant = full;
       packages = { inherit fribidi; };
+      flagPrefix = "lib";
     };
     gme = {
       variant = full;
       packages = { inherit game-music-emu; };
+      flagPrefix = "lib";
     };
     gnutls = { packages = { inherit gnutls; }; };
     gsm = {
       variant = full;
       packages = { inherit gsm; };
+      flagPrefix = "lib";
     };
     harfbuzz = {
       version = "6.1";
       packages = { inherit harfbuzz; };
+      flagPrefix = "lib";
     };
     iconv = { packages = { inherit libiconv; }; }; # On Linux this should be in libc, do we really need it?
     jack = {
       gate = !stdenv.isDarwin;
       variant = full;
       packages = { inherit libjack2; };
+      flagPrefix = "lib";
     };
     jxl = {
       variant = full;
       version = "5";
       packages = { inherit libjxl; };
+      flagPrefix = "lib";
     };
     ladspa = {
       variant = full;
@@ -222,16 +268,22 @@ let
       gate = with stdenv.hostPlatform; isLinux && !isAarch;
       variant = full;
       packages = { inherit intel-media-sdk; };
+      flagPrefix = "lib";
     };
     modplug = {
       gate = !stdenv.isDarwin;
       variant = full;
       packages = { inherit libmodplug; };
+      flagPrefix = "lib";
+    };
+    mp3lame = {
+      packages = { inherit lame; };
+      flagPrefix = "lib";
     };
-    mp3lame = { packages = { inherit lame; }; };
     mysofa = {
       variant = full;
       packages = { inherit libmysofa; };
+      flagPrefix = "lib";
     };
     nvdec = {
       inherit (config.nvcodec) gate;
@@ -239,7 +291,10 @@ let
     nvenc = {
       inherit (config.nvcodec) gate;
     };
-    ogg = { packages = { inherit libogg; }; };
+    ogg = {
+      packages = { inherit libogg; };
+      flags = [ ]; # There is no flag for OGG?!
+    };
     openal = {
       variant = full;
       packages = { inherit openal; };
@@ -248,10 +303,11 @@ let
       variant = full;
       packages = { inherit ocl-icd opencl-headers; };
     };
-    opencoreamrnb = {
+    opencore-amr = {
       gate = config.gplv3;
       variant = full;
       packages = { inherit opencore-amr; };
+      flags = [ "libopencore-amrnb" "libopencore-amrwb" ];
     };
     opengl = {
       gate = !stdenv.isDarwin;
@@ -261,16 +317,22 @@ let
     openh264 = {
       variant = full;
       packages = { inherit openh264; };
+      flagPrefix = "lib";
     };
     openjpeg = {
       variant = full;
       packages = { inherit openjpeg; };
+      flagPrefix = "lib";
     };
     openmpt = {
       variant = full;
       packages = { inherit libopenmpt; };
+      flagPrefix = "lib";
+    };
+    opus = {
+      packages = { inherit libopus; };
+      flagPrefix = "lib";
     };
-    opus = { packages = { inherit libopus; }; };
     placebo = {
       gate = !stdenv.isDarwin;
       variant = full;
@@ -281,33 +343,40 @@ let
           then libplacebo
           else libplacebo_5;
       };
+      flagPrefix = "lib";
     };
     pulse = {
       gate = stdenv.isLinux;
       variant = small;
       packages = { inherit libpulseaudio; };
+      flagPrefix = "lib";
     };
     qrencode = {
       variant = full;
       version = "7";
       packages = { inherit qrencode; };
+      flagPrefix = "lib";
     };
     quirc = {
       variant = full;
       version = "7";
       packages = { inherit quirc; };
+      flagPrefix = "lib";
     };
     rav1e = {
       variant = full;
       packages = { inherit rav1e; };
+      flagPrefix = "lib";
     };
     rtmp = {
       variant = full;
       packages = { inherit rtmpdump; };
+      flagPrefix = "lib";
     };
     samba = {
       variant = full;
       packages = { inherit samba; };
+      flags = [ "libsmbclient" ];
     };
     sdl2 = {
       variant = small;
@@ -318,27 +387,47 @@ let
       variant = full;
       version = "5";
       packages = { inherit shaderc; };
+      flagPrefix = "lib";
+    };
+    soxr = {
+      packages = { inherit soxr; };
+      flagPrefix = "lib";
+    };
+    speex = {
+      packages = { inherit speex; };
+      flagPrefix = "lib";
+    };
+    srt = {
+      packages = { inherit srt; };
+      flagPrefix = "lib";
+    };
+    ssh = {
+      packages = { inherit libssh; };
+      flagPrefix = "lib";
     };
-    soxr = { packages = { inherit soxr; }; };
-    speex = { packages = { inherit speex; }; };
-    srt = { packages = { inherit srt; }; };
-    ssh = { packages = { inherit libssh; }; };
     svg = {
       variant = full;
       packages = { inherit librsvg; };
+      flags = [ "librsvg" ];
     };
     svtav1 = {
       gate = !stdenv.isAarch64 && !stdenv.hostPlatform.isMinGW;
       packages = { inherit svt-av1; };
+      flagPrefix = "lib";
     };
     tensorflow = {
       gate = false;
       packages = { inherit libtensorflow; };
+      flagPrefix = "lib";
+    };
+    theora = {
+      packages = { inherit libtheora; };
+      flagPrefix = "lib";
     };
-    theora = { packages = { inherit libtheora; }; };
     v4l2 = {
       gate = stdenv.isLinux;
       packages = { inherit libv4l; };
+      flags = [ "libv4l2" "v4l2-m2m" ];
     };
     vaapi = {
       gate = with stdenv; isLinux || isFreeBSD;
@@ -359,26 +448,34 @@ let
       gate = config.gpl;
       variant = full;
       packages = { inherit vid-stab; };
+      flagPrefix = "lib";
     };
     vmaf = {
       gate = !stdenv.isAarch64;
       variant = full;
       version = "5";
       packages = { inherit libvmaf; };
+      flagPrefix = "lib";
     };
-    voamrwbenc = {
+    vo-amrwbenc = {
       gate = config.gplv3;
       variant = full;
       packages = { inherit vo-amrwbenc; };
+      flagPrefix = "lib";
+    };
+    vorbis = {
+      packages = { inherit libvorbis; };
+      flagPrefix = "lib";
     };
-    vorbis = { packages = { inherit libvorbis; }; };
     vpl = {
       gate = false;
       packages = { inherit libvpl; };
+      flagPrefix = "lib";
     };
     vpx = {
       gate = stdenv.buildPlatform == stdenv.hostPlatform;
       packages = { inherit libvpx; };
+      flagPrefix = "lib";
     };
     vulkan = {
       gate = !stdenv.isDarwin;
@@ -387,38 +484,54 @@ let
     webp = {
       variant = full;
       packages = { inherit libwebp; };
+      flagPrefix = "lib";
     };
     x264 = {
       gate = config.gpl;
       packages = { inherit x264; };
+      flagPrefix = "lib";
     };
     x265 = {
       gate = config.gpl;
       packages = { inherit x265; };
+      flagPrefix = "lib";
     };
     xavs = {
       gate = config.gpl;
       variant = full;
       packages = { inherit xavs; };
+      flagPrefix = "lib";
     };
     xcb = {
-      gate = with (lib.mapAttrs (n: v: v.enable) config); xcbshape || xcbshm || xcbxfixes;
+      gate = with (lib.mapAttrs (n: v: v.enable) config); xcb-shape || xcb-shm || xcb-xfixes;
       packages = { inherit libxcb; };
+      flagPrefix = "lib";
+    };
+    xcb-shape = {
+      variant = full;
+      flagPrefix = "lib";
+    };
+    xcb-shm = {
+      variant = full;
+      flagPrefix = "lib";
+    };
+    xcb-xfixes = {
+      variant = full;
+      flagPrefix = "lib";
     };
-    xcbshape = { variant = full; };
-    xcbshm = { variant = full; };
-    xcbxfixes = { variant = full; };
     xevd = {
       gate = stdenv.hostPlatform.isx86;
       variant = full;
       version = "7";
       packages = { inherit xevd; };
+      flagPrefix = "lib";
     };
     xeve = {
       gate = stdenv.hostPlatform.isx86;
       variant = full;
       version = "7";
       packages = { inherit xeve; };
+      flagPrefix = "lib";
     };
     xlib = {
       variant = full;
@@ -427,16 +540,22 @@ let
     xml2 = {
       variant = full;
       packages = { inherit libxml2; };
+      flagPrefix = "lib";
     };
     xvid = {
       gate = config.gpl;
       packages = { inherit xvidcore; };
+      flagPrefix = "lib";
+    };
+    zimg = {
+      packages = { inherit zimg; };
+      flagPrefix = "lib";
     };
-    zimg = { packages = { inherit zimg; }; };
     zlib = { packages = { inherit zlib; }; };
     zmq = {
       variant = full;
       packages = { inherit zeromq4; };
+      flagPrefix = "lib";
     };
   };
 in
