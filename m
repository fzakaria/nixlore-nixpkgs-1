From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] port buildInputs
Date: Fri, 17 May 2024 12:01:13 +0000
Message-ID: <312432.patch.3afb8b1956fa@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/3afb8b1956face5cc555545adecd99ed37415bb4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now produces the same buildInputs (modulo order) as the regular ffmpeg
---
 pkgs/development/libraries/ffmpeg/generic.nix | 111 +----
 pkgs/development/libraries/ffmpeg/options.nix | 471 +++++++++++++++---
 2 files changed, 408 insertions(+), 174 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 2b72c58ea594..33ed8e974b96 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -321,6 +321,7 @@
 , testers
 
 , configuration ? { }
+, pkgs # TODO
 }:
 
 /* Maintainer notes:
@@ -338,18 +339,21 @@
 
 let
   inherit (lib) optional optionals optionalString enableFeature versionOlder versionAtLeast;
+  variants = lib.genAttrs [ "headless" "small" "full" ] lib.id;
   eval = lib.evalModules {
     modules = [
       ./options.nix
       configuration
       {
         _module.args = {
-          inherit stdenv;
+          inherit stdenv pkgs version variants;
+          variant = ffmpegVariant;
         };
       }
     ];
   };
   inherit (eval) config;
+  inherit (config) features;
 in
 
 
@@ -543,8 +547,8 @@ stdenv.mkDerivation (finalAttrs: {
     /*
      *  External libraries
      */
-    (enableFeature config.alsa "alsa")
-    (enableFeature config.aom "libaom")
+    (enableFeature features.alsa.enable "alsa")
+    (enableFeature features.aom.enable "libaom")
     (enableFeature withAppKit "appkit")
   ] ++ optionals (versionAtLeast version "6.1") [
     (enableFeature withAribcaption "libaribcaption")
@@ -693,99 +697,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ removeReferencesTo addOpenGLRunpath perl pkg-config texinfo yasm ]
   ++ optionals withCudaLLVM [ clang ];
 
-  buildInputs = []
-  ++ optionals config.alsa [ alsa-lib ]
-  ++ optionals config.aom [ libaom ]
-  ++ optionals withAppKit [ AppKit ]
-  ++ optionals withAribcaption [ libaribcaption ]
-  ++ optionals withAss [ libass ]
-  ++ optionals withAudioToolbox [ AudioToolbox ]
-  ++ optionals withAvFoundation [ AVFoundation ]
-  ++ optionals withAvisynth [ avisynthplus ]
-  ++ optionals withBluray [ libbluray ]
-  ++ optionals withBs2b [ libbs2b ]
-  ++ optionals withBzlib [ bzip2 ]
-  ++ optionals withCaca [ libcaca ]
-  ++ optionals withCelt [ celt ]
-  ++ optionals withChromaprint [ chromaprint ]
-  ++ optionals withCodec2 [ codec2 ]
-  ++ optionals withCoreImage [ CoreImage ]
-  ++ optionals withDav1d [ dav1d ]
-  ++ optionals withDc1394 [ libdc1394 libraw1394 ]
-  ++ optionals withDrm [ libdrm ]
-  ++ optionals withDvdnav [ libdvdnav ]
-  ++ optionals withDvdread [ libdvdread ]
-  ++ optionals withFdkAac [ fdk_aac ]
-  ++ optionals withNvcodec [ (if (lib.versionAtLeast version "6") then nv-codec-headers-12 else nv-codec-headers) ]
-  ++ optionals withFlite [ flite ]
-  ++ optionals withFontconfig [ fontconfig ]
-  ++ optionals withFreetype [ freetype ]
-  ++ optionals withFrei0r [ frei0r ]
-  ++ optionals withFribidi [ fribidi ]
-  ++ optionals withGme [ game-music-emu ]
-  ++ optionals withGnutls [ gnutls ]
-  ++ optionals withGsm [ gsm ]
-  ++ optionals withHarfbuzz [ harfbuzz ]
-  ++ optionals withIconv [ libiconv ] # On Linux this should be in libc, do we really need it?
-  ++ optionals withJack [ libjack2 ]
-  ++ optionals withJxl [ libjxl ]
-  ++ optionals withLadspa [ ladspaH ]
-  ++ optionals withLzma [ xz ]
-  ++ optionals withMfx [ intel-media-sdk ]
-  ++ optionals withModplug [ libmodplug ]
-  ++ optionals withMp3lame [ lame ]
-  ++ optionals withMysofa [ libmysofa ]
-  ++ optionals withOgg [ libogg ]
-  ++ optionals withOpenal [ openal ]
-  ++ optionals withOpencl [ ocl-icd opencl-headers ]
-  ++ optionals (withOpencoreAmrnb || withOpencoreAmrwb) [ opencore-amr ]
-  ++ optionals withOpengl [ libGL libGLU ]
-  ++ optionals withOpenh264 [ openh264 ]
-  ++ optionals withOpenjpeg [ openjpeg ]
-  ++ optionals withOpenmpt [ libopenmpt ]
-  ++ optionals withOpus [ libopus ]
-  ++ optionals withPlacebo [ (if (lib.versionAtLeast version "6.1") then libplacebo else libplacebo_5) vulkan-headers ]
-  ++ optionals withPulse [ libpulseaudio ]
-  ++ optionals withQrencode [ qrencode ]
-  ++ optionals withQuirc [ quirc ]
-  ++ optionals withRav1e [ rav1e ]
-  ++ optionals withRtmp [ rtmpdump ]
-  ++ optionals withSamba [ samba ]
-  ++ optionals withSdl2 [ SDL2 ]
-  ++ optionals withShaderc [ shaderc ]
-  ++ optionals withSoxr [ soxr ]
-  ++ optionals withSpeex [ speex ]
-  ++ optionals withSrt [ srt ]
-  ++ optionals withSsh [ libssh ]
-  ++ optionals withSvg [ librsvg ]
-  ++ optionals withSvtav1 [ svt-av1 ]
-  ++ optionals withTensorflow [ libtensorflow ]
-  ++ optionals withTheora [ libtheora ]
-  ++ optionals withV4l2 [ libv4l ]
-  ++ optionals withVaapi [ (if withSmallDeps then libva else libva-minimal) ]
-  ++ optionals withVdpau [ libvdpau ]
-  ++ optionals withVideoToolbox [ VideoToolbox ]
-  ++ optionals withVidStab [ vid-stab ]
-  ++ optionals withVmaf [ libvmaf ]
-  ++ optionals withVoAmrwbenc [ vo-amrwbenc ]
-  ++ optionals withVorbis [ libvorbis ]
-  ++ optionals withVpl [ libvpl ]
-  ++ optionals withVpx [ libvpx ]
-  ++ optionals withVulkan [ vulkan-headers vulkan-loader ]
-  ++ optionals withWebp [ libwebp ]
-  ++ optionals withX264 [ x264 ]
-  ++ optionals withX265 [ x265 ]
-  ++ optionals withXavs [ xavs ]
-  ++ optionals withXcb [ libxcb ]
-  ++ optionals withXevd [ xevd ]
-  ++ optionals withXeve [ xeve ]
-  ++ optionals withXlib [ libX11 libXv libXext ]
-  ++ optionals withXml2 [ libxml2 ]
-  ++ optionals withXvid [ xvidcore ]
-  ++ optionals withZimg [ zimg ]
-  ++ optionals withZlib [ zlib ]
-  ++ optionals withZmq [ zeromq4 ]
-  ;
+  buildInputs = lib.pipe eval.config.features [
+    (lib.filterAttrs (n: v: v.enable))
+    (lib.filterAttrs (n: v: lib.versionAtLeast version v.version))
+    (lib.mapAttrsToList (n: v: lib.attrValues v.packages))
+    lib.flatten
+  ];
 
   buildFlags = [ "all" ]
     ++ optional buildQtFaststart "tools/qt-faststart"; # Build qt-faststart executable
@@ -835,6 +752,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.config = config;
+  passthru.variants = variants;
 
   meta = with lib; {
     description = "A complete, cross-platform solution to record, convert and stream audio and video";
diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
index f181d1f3062c..2e847ac97bce 100644
--- a/pkgs/development/libraries/ffmpeg/options.nix
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -3,18 +3,34 @@
   config,
   stdenv,
   pkgs, # TODO
+  version,
+  variant,
+  variants,
   ...
 }:
 
 
 let
-  ffmpegFlag = lib.types.submodule {
+  isInVariant = v:
+    let
+      checks = rec {
+        full = variant == variants.full;
+        small = variant == variants.small || full;
+        headless = variant == variants.headless || small;
+      };
+    in checks.${v} or false;
+  ffmpegFlag = lib.types.submodule ({ config, ... }: {
     options = {
-      enable = lib.mkEnableOption "Whether to enable this flag.";
+      enable = lib.mkEnableOption "Whether to enable this feature." // lib.mkOption {
+        # TODO this works but doesn't allow for convenient overrides yet. You
+        # can easily override enable = true but it will still be gated behind
+        # the variant check.
+        default = isInVariant config.variant && config.gate;
+      };
       packages = lib.mkOption {
         type = with lib.types; attrsOf package;
         default = { };
-        description = "The dependencies required to enable this flag.";
+        description = "The dependencies required to enable this feature.";
       };
       version = lib.mkOption {
         type = lib.types.str;
@@ -26,8 +42,19 @@ let
         default = "headless";
         # description = policy here
       };
+
+      # TODO how to handle this better?
+      # Could you make use of priorities here?
+      # Use config = ?
+      gate = lib.mkOption {
+        default = true;
+        description = ''
+          Gates the default value for {option}`enable` behind a boolean. Use
+          this to disable certain features on certain platforms by default.
+        '';
+      };
     };
-  };
+  });
 
   mkFfmpegOption = name: default: lib.mkOption {
     description = "Whether to enable ${name} in ffmpeg";
@@ -35,105 +62,393 @@ let
     inherit default; # Default done via ffmpegFlag type
   };
 
-  featureOptions =
+  inherit (variants) headless small full;
+
+  featureOptions = config:
+    # FIXME
     with pkgs;
+    with pkgs.darwin.apple_sdk.frameworks;
+    with pkgs.xorg;
     {
-    config.alsa = { packages = { inherit alsa-lib; }; };
-    config.aom = { packages = { inherit libaom; }; };
-    appkit = { packages = { inherit AppKit; }; };
-    aribcaption = { packages = { inherit libaribcaption; }; };
-    ass = { packages = { inherit libass; }; };
-    audiotoolbox = { packages = { inherit AudioToolbox; }; };
-    avfoundation = { packages = { inherit AVFoundation; }; };
-    avisynth = { packages = { inherit avisynthplus; }; };
-    bluray = { packages = { inherit libbluray; }; };
-    bs2b = { packages = { inherit libbs2b; }; };
+    alsa = { packages = { inherit alsa-lib; }; };
+    aom = {
+      variant = full;
+      packages = { inherit libaom; };
+    };
+    appkit = {
+      gate = stdenv.isDarwin;
+      packages = { inherit AppKit; };
+    };
+    aribcaption = {
+      variant = full;
+      packages = { inherit libaribcaption; };
+    };
+    ass = {
+      gate = stdenv.hostPlatform == stdenv.buildPlatform;
+      packages = { inherit libass; };
+    };
+    audiotoolbox = {
+      gate = stdenv.isDarwin;
+      packages = { inherit AudioToolbox; };
+    };
+    avfoundation = {
+      gate = stdenv.isDarwin;
+      packages = { inherit AVFoundation; };
+    };
+    avisynth = {
+      variant = full;
+      packages = { inherit avisynthplus; };
+    };
+    bluray = {
+      variant = full;
+      packages = { inherit libbluray; };
+    };
+    bs2b = {
+      variant = full;
+      packages = { inherit libbs2b; };
+    };
     bzlib = { packages = { inherit bzip2; }; };
-    caca = { packages = { inherit libcaca; }; };
-    celt = { packages = { inherit celt; }; };
-    chromaprint = { packages = { inherit chromaprint; }; };
-    codec2 = { packages = { inherit codec2; }; };
-    coreimage = { packages = { inherit CoreImage; }; };
+    caca = {
+      variant = full;
+      packages = { inherit libcaca; };
+    };
+    celt = {
+      variant = full;
+      packages = { inherit celt; };
+    };
+    chromaprint = {
+      variant = full;
+      packages = { inherit chromaprint; };
+    };
+    codec2 = {
+      variant = full;
+      packages = { inherit codec2; };
+    };
+    coreimage = {
+      gate = stdenv.isDarwin;
+      packages = { inherit CoreImage; };
+    };
+    cuda = {
+      inherit (config.nvcodec) gate;
+      variant = full;
+    };
+    cudallvm = {
+      variant = full;
+    };
+    cuvid = {
+      inherit (config.nvcodec) gate;
+    };
     dav1d = { packages = { inherit dav1d; }; };
-    dc1394 = { packages = { inherit libdc1394 libraw1394; }; };
-    drm = { packages = { inherit libdrm; }; };
-    dvdnav = { packages = { inherit libdvdnav; }; };
-    dvdread = { packages = { inherit libdvdread; }; };
-    fdkaac = { packages = { inherit fdk_aac; }; };
-    nvcodec = { packages = { inherit (if (lib.versionAtLeast version "6") then nv-codec-headers-12 else nv-codec-headers); }; };
-    flite = { packages = { inherit flite; }; };
+    dc1394 = {
+      gate = !stdenv.isDarwin;
+      variant = full;
+      packages = { inherit libdc1394 libraw1394; };
+    };
+    drm = {
+      gate = with stdenv; isLinux || isFreeBSD;
+      packages = { inherit libdrm; };
+    };
+    dvdnav = {
+      gate = config.gpl;
+      variant = full;
+      version = "7";
+      packages = { inherit libdvdnav; };
+    };
+    dvdread = {
+      gate = config.gpl;
+      variant = full;
+      version = "7";
+      packages = { inherit libdvdread; };
+    };
+    fdkaac = {
+      gate = with config; !gpl || unfree;
+      variant = full;
+      packages = { inherit fdk_aac; };
+    };
+    nvcodec = {
+      gate = with stdenv; !isDarwin && !isAarch32 && !hostPlatform.isRiscV && hostPlatform == buildPlatform;
+      packages = {
+        nv-codec-headers =
+          if lib.versionAtLeast version "6"
+          then nv-codec-headers-12
+          else nv-codec-headers;
+      };
+    };
+    flite = {
+      variant = full;
+      packages = { inherit flite; };
+    };
     fontconfig = { packages = { inherit fontconfig; }; };
     freetype = { packages = { inherit freetype; }; };
-    frei0r = { packages = { inherit frei0r; }; };
-    fribidi = { packages = { inherit fribidi; }; };
-    gme = { packages = { inherit game-music-emu; }; };
+    frei0r = {
+      gate = config.gpl;
+      variant = full;
+      packages = { inherit frei0r; };
+    };
+    fribidi = {
+      variant = full;
+      packages = { inherit fribidi; };
+    };
+    gme = {
+      variant = full;
+      packages = { inherit game-music-emu; };
+    };
     gnutls = { packages = { inherit gnutls; }; };
-    gsm = { packages = { inherit gsm; }; };
-    harfbuzz = { packages = { inherit harfbuzz; }; };
+    gsm = {
+      variant = full;
+      packages = { inherit gsm; };
+    };
+    harfbuzz = {
+      version = "6.1";
+      packages = { inherit harfbuzz; };
+    };
     iconv = { packages = { inherit libiconv; }; }; # On Linux this should be in libc, do we really need it?
-    jack = { packages = { inherit libjack2; }; };
-    jxl = { packages = { inherit libjxl; }; };
-    ladspa = { packages = { inherit ladspaH; }; };
+    jack = {
+      gate = !stdenv.isDarwin;
+      variant = full;
+      packages = { inherit libjack2; };
+    };
+    jxl = {
+      variant = full;
+      version = "5";
+      packages = { inherit libjxl; };
+    };
+    ladspa = {
+      variant = full;
+      packages = { inherit ladspaH; };
+    };
     lzma = { packages = { inherit xz; }; };
-    mfx = { packages = { inherit intel-media-sdk; }; };
-    modplug = { packages = { inherit libmodplug; }; };
+    mfx = {
+      gate = with stdenv.hostPlatform; isLinux && !isAarch;
+      variant = full;
+      packages = { inherit intel-media-sdk; };
+    };
+    modplug = {
+      gate = !stdenv.isDarwin;
+      variant = full;
+      packages = { inherit libmodplug; };
+    };
     mp3lame = { packages = { inherit lame; }; };
-    mysofa = { packages = { inherit libmysofa; }; };
+    mysofa = {
+      variant = full;
+      packages = { inherit libmysofa; };
+    };
+    nvdec = {
+      inherit (config.nvcodec) gate;
+    };
+    nvenc = {
+      inherit (config.nvcodec) gate;
+    };
     ogg = { packages = { inherit libogg; }; };
-    openal = { packages = { inherit openal; }; };
-    opencl = { packages = { inherit ocl-icd opencl-headers; }; };
-    hopencoreamrnb = { packages = { inherit opencore-amr; }; };
-    opengl = { packages = { inherit libGL libGLU; }; };
-    openh264 = { packages = { inherit openh264; }; };
-    openjpeg = { packages = { inherit openjpeg; }; };
-    openmpt = { packages = { inherit libopenmpt; }; };
+    openal = {
+      variant = full;
+      packages = { inherit openal; };
+    };
+    opencl = {
+      variant = full;
+      packages = { inherit ocl-icd opencl-headers; };
+    };
+    opencoreamrnb = {
+      gate = config.gplv3;
+      variant = full;
+      packages = { inherit opencore-amr; };
+    };
+    opengl = {
+      gate = !stdenv.isDarwin;
+      variant = full;
+      packages = { inherit libGL libGLU; };
+    };
+    openh264 = {
+      variant = full;
+      packages = { inherit openh264; };
+    };
+    openjpeg = {
+      variant = full;
+      packages = { inherit openjpeg; };
+    };
+    openmpt = {
+      variant = full;
+      packages = { inherit libopenmpt; };
+    };
     opus = { packages = { inherit libopus; }; };
-    placebo = { packages = { inherit (if (lib.versionAtLeast version "6.1") then libplacebo else libplacebo_5) vulkan-headers; }; };
-    pulse = { packages = { inherit libpulseaudio; }; };
-    qrencode = { packages = { inherit qrencode; }; };
-    quirc = { packages = { inherit quirc; }; };
-    rav1e = { packages = { inherit rav1e; }; };
-    rtmp = { packages = { inherit rtmpdump; }; };
-    samba = { packages = { inherit samba; }; };
-    sdl2 = { packages = { inherit SDL2; }; };
-    shaderc = { packages = { inherit shaderc; }; };
+    placebo = {
+      gate = !stdenv.isDarwin;
+      variant = full;
+      packages = {
+        inherit vulkan-headers;
+        libplacebo =
+          if lib.versionAtLeast version "6.1"
+          then libplacebo
+          else libplacebo_5;
+      };
+    };
+    pulse = {
+      gate = stdenv.isLinux;
+      variant = small;
+      packages = { inherit libpulseaudio; };
+    };
+    qrencode = {
+      variant = full;
+      version = "7";
+      packages = { inherit qrencode; };
+    };
+    quirc = {
+      variant = full;
+      version = "7";
+      packages = { inherit quirc; };
+    };
+    rav1e = {
+      variant = full;
+      packages = { inherit rav1e; };
+    };
+    rtmp = {
+      variant = full;
+      packages = { inherit rtmpdump; };
+    };
+    samba = {
+      variant = full;
+      packages = { inherit samba; };
+    };
+    sdl2 = {
+      variant = small;
+      packages = { inherit SDL2; };
+    };
+    shaderc = {
+      gate = !stdenv.isDarwin;
+      variant = full;
+      version = "5";
+      packages = { inherit shaderc; };
+    };
     soxr = { packages = { inherit soxr; }; };
     speex = { packages = { inherit speex; }; };
     srt = { packages = { inherit srt; }; };
     ssh = { packages = { inherit libssh; }; };
-    svg = { packages = { inherit librsvg; }; };
-    svtav1 = { packages = { inherit svt-av1; }; };
-    tensorflow = { packages = { inherit libtensorflow; }; };
+    svg = {
+      variant = full;
+      packages = { inherit librsvg; };
+    };
+    svtav1 = {
+      gate = !stdenv.isAarch64 && !stdenv.hostPlatform.isMinGW;
+      packages = { inherit svt-av1; };
+    };
+    tensorflow = {
+      gate = false;
+      packages = { inherit libtensorflow; };
+    };
     theora = { packages = { inherit libtheora; }; };
-    v4l2 = { packages = { inherit libv4l; }; };
-    vaapi = { packages = { inherit (if withSmallDeps then libva else libva-minimal); }; };
-    vdpau = { packages = { inherit libvdpau; }; };
-    videotoolbox = { packages = { inherit VideoToolbox; }; };
-    vidstab = { packages = { inherit vid-stab; }; };
-    vmaf = { packages = { inherit libvmaf; }; };
-    voamrwbenc = { packages = { inherit vo-amrwbenc; }; };
+    v4l2 = {
+      gate = stdenv.isLinux;
+      packages = { inherit libv4l; };
+    };
+    vaapi = {
+      gate = with stdenv; isLinux || isFreeBSD;
+      packages = {
+        libva = if variant == headless then libva-minimal else libva;
+      };
+    };
+    vdpau = {
+      gate = !stdenv.hostPlatform.isMinGW;
+      variant = small;
+      packages = { inherit libvdpau; };
+    };
+    videotoolbox = {
+      gate = stdenv.isDarwin;
+      packages = { inherit VideoToolbox; };
+    };
+    vidstab = {
+      gate = config.gpl;
+      variant = full;
+      packages = { inherit vid-stab; };
+    };
+    vmaf = {
+      gate = !stdenv.isAarch64;
+      variant = full;
+      version = "5";
+      packages = { inherit libvmaf; };
+    };
+    voamrwbenc = {
+      gate = config.gplv3;
+      variant = full;
+      packages = { inherit vo-amrwbenc; };
+    };
     vorbis = { packages = { inherit libvorbis; }; };
-    vpl = { packages = { inherit libvpl; }; };
-    vpx = { packages = { inherit libvpx; }; };
-    vulkan = { packages = { inherit vulkan-headers vulkan-loader; }; };
-    webp = { packages = { inherit libwebp; }; };
-    x264 = { packages = { inherit x264; }; };
-    x265 = { packages = { inherit x265; }; };
-    xavs = { packages = { inherit xavs; }; };
-    xcb = { packages = { inherit libxcb; }; };
-    xevd = { packages = { inherit xevd; }; };
-    xeve = { packages = { inherit xeve; }; };
-    xlib = { packages = { inherit libX11 libXv libXext; }; };
-    xml2 = { packages = { inherit libxml2; }; };
-    xvid = { packages = { inherit xvidcore; }; };
+    vpl = {
+      gate = false;
+      packages = { inherit libvpl; };
+    };
+    vpx = {
+      gate = stdenv.buildPlatform == stdenv.hostPlatform;
+      packages = { inherit libvpx; };
+    };
+    vulkan = {
+      gate = !stdenv.isDarwin;
+      variant = small;
+      packages = { inherit vulkan-headers vulkan-loader; }; };
+    webp = {
+      variant = full;
+      packages = { inherit libwebp; };
+    };
+    x264 = {
+      gate = config.gpl;
+      packages = { inherit x264; };
+    };
+    x265 = {
+      gate = config.gpl;
+      packages = { inherit x265; };
+    };
+    xavs = {
+      gate = config.gpl;
+      variant = full;
+      packages = { inherit xavs; };
+    };
+    xcb = {
+      gate = with (lib.mapAttrs (n: v: v.enable) config); xcbshape || xcbshm || xcbxfixes;
+      packages = { inherit libxcb; };
+    };
+    xcbshape = { variant = full; };
+    xcbshm = { variant = full; };
+    xcbxfixes = { variant = full; };
+    xevd = {
+      gate = stdenv.hostPlatform.isx86;
+      variant = full;
+      version = "7";
+      packages = { inherit xevd; };
+    };
+    xeve = {
+      gate = stdenv.hostPlatform.isx86;
+      variant = full;
+      version = "7";
+      packages = { inherit xeve; };
+    };
+    xlib = {
+      variant = full;
+      packages = { inherit libX11 libXv libXext; };
+    };
+    xml2 = {
+      variant = full;
+      packages = { inherit libxml2; };
+    };
+    xvid = {
+      gate = config.gpl;
+      packages = { inherit xvidcore; };
+    };
     zimg = { packages = { inherit zimg; }; };
     zlib = { packages = { inherit zlib; }; };
-    zmq = { packages = { inherit zeromq4; }; };
+    zmq = {
+      variant = full;
+      packages = { inherit zeromq4; };
+    };
   };
 in
 
 {
   options = {
+    features = lib.mapAttrs mkFfmpegOption (featureOptions (config.features // { gpl = true; gplv3 = true; unfree = false; })); # TODO
+    foo = lib.mkOption { default = isInVariant "full"; };
 
   };
+
+  # config = {
+  #   features.tensorflow.gate = true;
+  # };
 }
