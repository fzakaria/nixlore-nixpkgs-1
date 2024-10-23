From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] openjfx{17,21,23}: deduplicate into `generic.nix`
Date: Wed, 23 Oct 2024 15:43:52 +0000
Message-ID: <350736.patch.f05216c37302@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736/commits/f05216c37302b8e12e0bc13856e19353a48972c0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/openjdk/openjfx/17/default.nix  |  98 --------
 .../backport-ffmpeg-6-support-jfx11.patch     |  70 ++++++
 .../backport-ffmpeg-7-support-jfx11.patch     | 155 +++++++++++++
 .../compilers/openjdk/openjfx/17/source.json  |   6 +
 .../compilers/openjdk/openjfx/21/default.nix  |  94 --------
 .../backport-ffmpeg-7-support-jfx21.patch     | 213 ++++++++++++++++++
 .../compilers/openjdk/openjfx/21/source.json  |   6 +
 .../compilers/openjdk/openjfx/23/default.nix  | 111 ---------
 .../compilers/openjdk/openjfx/23/source.json  |   6 +
 .../backport-ffmpeg-6-support-jfx11.patch     |  70 ------
 .../backport-ffmpeg-7-support-jfx11.patch     | 155 -------------
 .../backport-ffmpeg-7-support-jfx21.patch     | 213 ------------------
 .../compilers/openjdk/openjfx/generic.nix     | 172 ++++++++------
 pkgs/top-level/java-packages.nix              |   6 +-
 14 files changed, 567 insertions(+), 808 deletions(-)
 delete mode 100644 pkgs/development/compilers/openjdk/openjfx/17/default.nix
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-6-support-jfx11.patch
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-7-support-jfx11.patch
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/17/source.json
 delete mode 100644 pkgs/development/compilers/openjdk/openjfx/21/default.nix
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/21/patches/backport-ffmpeg-7-support-jfx21.patch
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/21/source.json
 delete mode 100644 pkgs/development/compilers/openjdk/openjfx/23/default.nix
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/23/source.json
 delete mode 100644 pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-6-support-jfx11.patch
 delete mode 100644 pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx11.patch
 delete mode 100644 pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx21.patch

diff --git a/pkgs/development/compilers/openjdk/openjfx/17/default.nix b/pkgs/development/compilers/openjdk/openjfx/17/default.nix
deleted file mode 100644
index d43ffc8b6862..000000000000
--- a/pkgs/development/compilers/openjdk/openjfx/17/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{ stdenv, lib, pkgs, fetchFromGitHub, writeText, openjdk17_headless, gradle_7
-, pkg-config, perl, cmake, gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsa-lib
-, ffmpeg-headless, python3, ruby
-, withMedia ? true
-, withWebKit ? false
-}:
-
-let
-  pname = "openjfx-modular-sdk";
-  major = "17";
-  update = ".0.11";
-  build = "-ga";
-  repover = "${major}${update}${build}";
-  jdk = openjdk17_headless;
-  gradle = gradle_7;
-
-in stdenv.mkDerivation {
-  inherit pname;
-  version = "${major}${update}${build}";
-
-  src = fetchFromGitHub {
-    owner = "openjdk";
-    repo = "jfx${major}u";
-    rev = repover;
-    sha256 = "sha256-9VfXk2EfMebMyVKPohPRP2QXRFf8XemUtfY0JtBCHyw=";
-  };
-
-  patches = [
-    ../backport-ffmpeg-6-support-jfx11.patch
-    ../backport-ffmpeg-7-support-jfx11.patch
-  ];
-
-  buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsa-lib ffmpeg-headless ];
-  nativeBuildInputs = [ gradle perl pkg-config cmake gperf python3 ruby ];
-
-  dontUseCmakeConfigure = true;
-
-  config = writeText "gradle.properties" ''
-    CONF = Release
-    JDK_HOME = ${jdk.home}
-    COMPILE_MEDIA = ${lib.boolToString withMedia}
-    COMPILE_WEBKIT = ${lib.boolToString withWebKit}
-  '';
-
-  postPatch = ''
-    # Add missing includes for gcc-13 for webkit build:
-    sed -e '1i #include <cstdio>' \
-      -i modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/Heap.cpp \
-         modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/IsoSharedPageInlines.h
-
-    substituteInPlace modules/javafx.web/src/main/native/Source/JavaScriptCore/offlineasm/parser.rb \
-      --replace-fail "File.exists?" "File.exist?"
-
-    ln -s $config gradle.properties
-  '';
-
-  mitmCache = gradle.fetchDeps {
-    attrPath = "openjfx${major}";
-    pkg = pkgs."openjfx${major}".override { withWebKit = true; };
-    data = ./deps.json;
-  };
-
-  __darwinAllowLocalNetworking = true;
-
-  preBuild = ''
-    export NUMBER_OF_PROCESSORS=$NIX_BUILD_CORES
-    export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
-  '';
-
-  enableParallelBuilding = false;
-
-  gradleBuildTask = "sdk";
-
-  installPhase = ''
-    cp -r build/modular-sdk $out
-  '';
-
-  stripDebugList = [ "." ];
-
-  postFixup = ''
-    # Remove references to bootstrap.
-    export openjdkOutPath='${jdk.outPath}'
-    find "$out" -name \*.so | while read lib; do
-      new_refs="$(patchelf --print-rpath "$lib" | perl -pe 's,:?\Q$ENV{openjdkOutPath}\E[^:]*,,')"
-      patchelf --set-rpath "$new_refs" "$lib"
-    done
-  '';
-
-  disallowedReferences = [ jdk gradle.jdk ];
-
-  meta = with lib; {
-    homepage = "http://openjdk.java.net/projects/openjfx/";
-    license = licenses.gpl2;
-    description = "Next-generation Java client toolkit";
-    maintainers = with maintainers; [ abbradar ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-6-support-jfx11.patch b/pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-6-support-jfx11.patch
new file mode 100644
index 000000000000..2d75ecb9562a
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-6-support-jfx11.patch
@@ -0,0 +1,70 @@
+Backported from <https://github.com/openjdk/jfx/pull/1259>.
+
+Original author: Alexander Matveev <alexander.matveev@oracle.com>
+
+diff --git a/build.gradle b/build.gradle
+index 82dc7a7fa9..d1ae3b401f 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -3342,6 +3342,7 @@
+             media name: "ffmpeg-3.3.3", ext: "tar.gz"
+             media name: "ffmpeg-4.0.2", ext: "tar.gz"
+             media name: "ffmpeg-5.1.2", ext: "tar.gz"
++            media name: "ffmpeg-6.0", ext: "tar.gz"
+         }
+         implementation project(":base")
+         implementation project(":graphics")
+@@ -3484,7 +3485,7 @@
+             if (t.name == "linux") {
+                 // Pre-defined command line arguments
+                 def cfgCMDArgs = ["sh", "configure"]
+-                def commonCfgArgs = ["--enable-shared", "--disable-debug", "--disable-static", "--disable-yasm", "--disable-doc", "--disable-programs", "--disable-everything"]
++                def commonCfgArgs = ["--enable-shared", "--disable-debug", "--disable-static", "--disable-asm", "--disable-doc", "--disable-programs", "--disable-everything"]
+                 def codecsCfgArgs = ["--enable-decoder=aac,mp3,mp3float,h264", "--enable-parser=aac,h264", "--enable-demuxer=aac,h264,mpegts,mpegtsraw"]
+ 
+                 def copyLibAVStubs = {String fromDir, String toDir ->
+@@ -3688,8 +3689,8 @@
+                     doLast {
+                         project.ext.libav = [:]
+                         project.ext.libav.basedir = "${buildDir}/native/linux/ffmpeg"
+-                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2" ]
+-                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59" ]
++                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0" ]
++                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60" ]
+ 
+                         libav.versions.each { version ->
+                             def libavDir = "${libav.basedir}/ffmpeg-${version}"
+@@ -3769,7 +3770,7 @@
+                             project.ext.libav.libavffmpeg.versions = [ "56" ]
+                             project.ext.libav.ffmpeg = [:]
+                             project.ext.libav.ffmpeg.basedir = "${buildDir}/native/linux/ffmpeg/ffmpeg"
+-                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59" ]
++                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60" ]
+ 
+                             project.ext.libav.versions.each { version ->
+                                 def libavDir = "${project.ext.libav.basedir}-${version}"
+diff --git a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
+index 05f98ad3d1..b05bb68341 100644
+--- a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
++++ b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
+@@ -125,6 +125,7 @@
+                     dependencies.add("avplugin-ffmpeg-57");
+                     dependencies.add("avplugin-ffmpeg-58");
+                     dependencies.add("avplugin-ffmpeg-59");
++                    dependencies.add("avplugin-ffmpeg-60");
+                 }
+                 if (HostUtils.isMacOSX()) {
+                     dependencies.add("fxplugins");
+diff --git a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
+index 9f67de9062..ee64e4bafd 100644
+--- a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
++++ b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
+@@ -146,7 +146,7 @@
+ // For ffmpeg (libavcodec-ffmpeg.so)
+ static const int AVCODEC_FFMPEG_EXPLICIT_VERSIONS[] = { 56 };
+ // For libav or ffmpeg (libavcodec.so)
+-static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59 };
++static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60 };
+ 
+ /*
+  * Callback passed to dl_iterate_phdr(): finds the path of
diff --git a/pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-7-support-jfx11.patch b/pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-7-support-jfx11.patch
new file mode 100644
index 000000000000..edd49ddf4a99
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/17/patches/backport-ffmpeg-7-support-jfx11.patch
@@ -0,0 +1,155 @@
+Backported from <https://github.com/openjdk/jfx/pull/1552>.
+
+Original author: Alexander Matveev <alexander.matveev@oracle.com>
+
+diff --git a/build.gradle b/build.gradle
+index d1ae3b401f..848a385f36 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -3343,6 +3343,7 @@
+             media name: "ffmpeg-4.0.2", ext: "tar.gz"
+             media name: "ffmpeg-5.1.2", ext: "tar.gz"
+             media name: "ffmpeg-6.0", ext: "tar.gz"
++            media name: "ffmpeg-7.0.2", ext: "tar.gz"
+         }
+         implementation project(":base")
+         implementation project(":graphics")
+@@ -3689,8 +3690,8 @@
+                     doLast {
+                         project.ext.libav = [:]
+                         project.ext.libav.basedir = "${buildDir}/native/linux/ffmpeg"
+-                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0" ]
+-                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60" ]
++                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0", "7.0.2" ]
++                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60", "7.0.2" : "61" ]
+ 
+                         libav.versions.each { version ->
+                             def libavDir = "${libav.basedir}/ffmpeg-${version}"
+@@ -3770,7 +3771,7 @@
+                             project.ext.libav.libavffmpeg.versions = [ "56" ]
+                             project.ext.libav.ffmpeg = [:]
+                             project.ext.libav.ffmpeg.basedir = "${buildDir}/native/linux/ffmpeg/ffmpeg"
+-                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60" ]
++                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60", "61" ]
+ 
+                             project.ext.libav.versions.each { version ->
+                                 def libavDir = "${project.ext.libav.basedir}-${version}"
+diff --git a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
+index b05bb68341..2add519ed4 100644
+--- a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
++++ b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
+@@ -1,5 +1,5 @@
+ /*
+- * Copyright (c) 2010, 2022, Oracle and/or its affiliates. All rights reserved.
++ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
+  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
+  *
+  * This code is free software; you can redistribute it and/or modify it
+@@ -126,6 +126,7 @@
+                     dependencies.add("avplugin-ffmpeg-58");
+                     dependencies.add("avplugin-ffmpeg-59");
+                     dependencies.add("avplugin-ffmpeg-60");
++                    dependencies.add("avplugin-ffmpeg-61");
+                 }
+                 if (HostUtils.isMacOSX()) {
+                     dependencies.add("fxplugins");
+diff --git a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
+index ee64e4bafd..0204db4250 100644
+--- a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
++++ b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
+@@ -146,7 +146,7 @@
+ // For ffmpeg (libavcodec-ffmpeg.so)
+ static const int AVCODEC_FFMPEG_EXPLICIT_VERSIONS[] = { 56 };
+ // For libav or ffmpeg (libavcodec.so)
+-static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60 };
++static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60, 61 };
+ 
+ /*
+  * Callback passed to dl_iterate_phdr(): finds the path of
+diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
+index bb93df5f96..a09b954714 100644
+--- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
++++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
+@@ -1,5 +1,5 @@
+ /*
+- * Copyright (c) 2010, 2022, Oracle and/or its affiliates. All rights reserved.
++ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
+  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
+  *
+  * This code is free software; you can redistribute it and/or modify it
+@@ -50,5 +50,14 @@
+ // Do not call avcodec_register_all() and av_register_all()
+ // Not required since 58 and removed in 59
+ #define NO_REGISTER_ALL        (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(59,0,0))
++
++// Do not use reordered_opaque to pass PTS. Use AVPacket.pts/AVFrame.pts instead.
++// reordered_opaque is removed since 61.
++#define NO_REORDERED_OPAQUE    (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
++
++// Use AVCodecContext.frame_num instead of AVCodecContext.frame_number. They same
++// except frame_num is 64-bit and frame_number is 32-bit. Since 61.
++#define USE_FRAME_NUM          (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
++
+ #endif  /* AVDEFINES_H */
+ 
+diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
+index fe1f96b9cb..9179ef8b68 100644
+--- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
++++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
+@@ -397,10 +397,17 @@
+         if (av_new_packet(&decoder->packet, info.size) == 0)
+         {
+             memcpy(decoder->packet.data, info.data, info.size);
++#if NO_REORDERED_OPAQUE
++            if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
++                decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
++            else
++                decoder->packet.pts = AV_NOPTS_VALUE;
++#else // NO_REORDERED_OPAQUE
+             if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
+                 base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
+             else
+                 base->context->reordered_opaque = AV_NOPTS_VALUE;
++#endif // NO_REORDERED_OPAQUE
+ #if USE_SEND_RECEIVE
+             num_dec = avcodec_send_packet(base->context, &decoder->packet);
+             if (num_dec == 0)
+@@ -432,10 +439,17 @@
+         av_init_packet(&decoder->packet);
+         decoder->packet.data = info.data;
+         decoder->packet.size = info.size;
++#if NO_REORDERED_OPAQUE
++        if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
++            decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
++        else
++            decoder->packet.pts = AV_NOPTS_VALUE;
++#else // NO_REORDERED_OPAQUE
+         if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
+             base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
+         else
+             base->context->reordered_opaque = AV_NOPTS_VALUE;
++#endif // NO_REORDERED_OPAQUE
+ 
+ #if USE_SEND_RECEIVE
+         num_dec = avcodec_send_packet(base->context, &decoder->packet);
+@@ -480,10 +494,20 @@
+             }
+             else
+             {
++#if USE_FRAME_NUM
++                GST_BUFFER_OFFSET(outbuf) = base->context->frame_num;
++#else // USE_FRAME_NUM
+                 GST_BUFFER_OFFSET(outbuf) = base->context->frame_number;
++#endif // USE_FRAME_NUM
++#if NO_REORDERED_OPAQUE
++                if (base->frame->pts != AV_NOPTS_VALUE)
++                {
++                    GST_BUFFER_TIMESTAMP(outbuf) = base->frame->pts;
++#else // NO_REORDERED_OPAQUE
+                 if (base->frame->reordered_opaque != AV_NOPTS_VALUE)
+                 {
+                     GST_BUFFER_TIMESTAMP(outbuf) = base->frame->reordered_opaque;
++#endif // NO_REORDERED_OPAQUE
+                     GST_BUFFER_DURATION(outbuf) = GST_BUFFER_DURATION(buf); // Duration for video usually same
+                 }
+ 
diff --git a/pkgs/development/compilers/openjdk/openjfx/17/source.json b/pkgs/development/compilers/openjdk/openjfx/17/source.json
new file mode 100644
index 000000000000..932875548f4b
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/17/source.json
@@ -0,0 +1,6 @@
+{
+  "owner": "openjdk",
+  "repo": "jfx17u",
+  "rev": "17.0.11-ga",
+  "sha256": "sha256-9VfXk2EfMebMyVKPohPRP2QXRFf8XemUtfY0JtBCHyw="
+}
diff --git a/pkgs/development/compilers/openjdk/openjfx/21/default.nix b/pkgs/development/compilers/openjdk/openjfx/21/default.nix
deleted file mode 100644
index 5266f5d8072f..000000000000
--- a/pkgs/development/compilers/openjdk/openjfx/21/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ stdenv, lib, pkgs, fetchFromGitHub, writeText
-, openjdk21_headless, gradle_7, pkg-config, perl, cmake, gperf, gtk2, gtk3, libXtst
-, libXxf86vm, glib, alsa-lib, ffmpeg, python3, ruby
-, withMedia ? true
-, withWebKit ? false
-}:
-
-let
-  pname = "openjfx-modular-sdk";
-  major = "21";
-  update = ".0.3";
-  build = "-ga";
-  repover = "${major}${update}${build}";
-  jdk = openjdk21_headless;
-  gradle = gradle_7;
-
-in stdenv.mkDerivation {
-  inherit pname;
-  version = "${major}${update}${build}";
-
-  src = fetchFromGitHub {
-    owner = "openjdk";
-    repo = "jfx21u";
-    rev = repover;
-    hash = "sha256-7z0GIbkQwG9mXY9dssaicqaKpMo3FkNEpyAvkswoQQ4=";
-  };
-
-  patches = [
-    ../backport-ffmpeg-7-support-jfx21.patch
-  ];
-
-  buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsa-lib ffmpeg ];
-  nativeBuildInputs = [ gradle perl pkg-config cmake gperf python3 ruby ];
-
-  dontUseCmakeConfigure = true;
-
-  config = writeText "gradle.properties" ''
-    CONF = Release
-    JDK_HOME = ${jdk.home}
-    COMPILE_MEDIA = ${lib.boolToString withMedia}
-    COMPILE_WEBKIT = ${lib.boolToString withWebKit}
-  '';
-
-  postPatch = ''
-    # Add missing includes for gcc-13 for webkit build:
-    sed -e '1i #include <cstdio>' \
-      -i modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/Heap.cpp \
-         modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/IsoSharedPageInlines.h
-
-    ln -s $config gradle.properties
-  '';
-
-  mitmCache = gradle.fetchDeps {
-    attrPath = "openjfx${major}";
-    pkg = pkgs."openjfx${major}".override { withWebKit = true; };
-    data = ./deps.json;
-  };
-
-  __darwinAllowLocalNetworking = true;
-
-  preBuild = ''
-    export NUMBER_OF_PROCESSORS=$NIX_BUILD_CORES
-    export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
-  '';
-
-  enableParallelBuilding = false;
-
-  gradleBuildTask = "sdk";
-
-  installPhase = ''
-    cp -r build/modular-sdk $out
-  '';
-
-  stripDebugList = [ "." ];
-
-  postFixup = ''
-    # Remove references to bootstrap.
-    export openjdkOutPath='${jdk.outPath}'
-    find "$out" -name \*.so | while read lib; do
-      new_refs="$(patchelf --print-rpath "$lib" | perl -pe 's,:?\Q$ENV{openjdkOutPath}\E[^:]*,,')"
-      patchelf --set-rpath "$new_refs" "$lib"
-    done
-  '';
-
-  disallowedReferences = [ jdk gradle.jdk ];
-
-  meta = with lib; {
-    homepage = "https://openjdk.org/projects/openjfx/";
-    license = licenses.gpl2Classpath;
-    description = "Next-generation Java client toolkit";
-    maintainers = with maintainers; [ abbradar ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/compilers/openjdk/openjfx/21/patches/backport-ffmpeg-7-support-jfx21.patch b/pkgs/development/compilers/openjdk/openjfx/21/patches/backport-ffmpeg-7-support-jfx21.patch
new file mode 100644
index 000000000000..3e746b0cab8f
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/21/patches/backport-ffmpeg-7-support-jfx21.patch
@@ -0,0 +1,213 @@
+Backported from <https://github.com/openjdk/jfx/pull/1552>.
+
+Original author: Alexander Matveev <alexander.matveev@oracle.com>
+
+diff --git a/build.gradle b/build.gradle
+index f9dbc53076..77856226a6 100644
+--- a/build.gradle
++++ b/build.gradle
+@@ -2946,6 +2946,7 @@
+             media name: "ffmpeg-4.0.2", ext: "tar.gz"
+             media name: "ffmpeg-5.1.2", ext: "tar.gz"
+             media name: "ffmpeg-6.0", ext: "tar.gz"
++            media name: "ffmpeg-7.0.2", ext: "tar.gz"
+         }
+         implementation project(":base")
+         implementation project(":graphics")
+@@ -3292,8 +3293,8 @@
+                     doLast {
+                         project.ext.libav = [:]
+                         project.ext.libav.basedir = "${buildDir}/native/linux/ffmpeg"
+-                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0" ]
+-                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60" ]
++                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0", "7.0.2" ]
++                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60", "7.0.2" : "61" ]
+ 
+                         libav.versions.each { version ->
+                             def libavDir = "${libav.basedir}/ffmpeg-${version}"
+@@ -3373,7 +3374,7 @@
+                             project.ext.libav.libavffmpeg.versions = [ "56" ]
+                             project.ext.libav.ffmpeg = [:]
+                             project.ext.libav.ffmpeg.basedir = "${buildDir}/native/linux/ffmpeg/ffmpeg"
+-                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60" ]
++                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60", "61" ]
+ 
+                             project.ext.libav.versions.each { version ->
+                                 def libavDir = "${project.ext.libav.basedir}-${version}"
+diff --git a/gradle/verification-metadata.xml b/gradle/verification-metadata.xml
+index 887b9d100c..a10610b0f5 100644
+--- a/gradle/verification-metadata.xml
++++ b/gradle/verification-metadata.xml
+@@ -28,6 +28,11 @@
+             <sha256 value="f4ccf961403752c93961927715f524576d1f4dd02cd76d8c76aed3bbe6686656" origin="Generated by Gradle"/>
+          </artifact>
+       </component>
++      <component group="" name="ffmpeg-7.0.2" version="">
++         <artifact name="ffmpeg-7.0.2-.tar.gz">
++            <sha256 value="1233b3a93dd7517cc3c56b72a67f64041c044848d981e3deff4bebffa25f1054" origin="Generated by Gradle"/>
++         </artifact>
++      </component>
+       <component group="" name="icu4c-73_1-data-bin-l" version="">
+          <artifact name="icu4c-73_1-data-bin-l-.zip">
+             <sha256 value="4038298ee02a0c38917185ef8ff4ebde9c8b552c777fd03e4df6c6b4b1825e20" origin="Generated by Gradle"/>
+diff --git a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
+index 097004bd17..0c2ae1ddbc 100644
+--- a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
++++ b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
+@@ -1,5 +1,5 @@
+ /*
+- * Copyright (c) 2010, 2023, Oracle and/or its affiliates. All rights reserved.
++ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
+  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
+  *
+  * This code is free software; you can redistribute it and/or modify it
+@@ -127,6 +127,7 @@
+                     dependencies.add("avplugin-ffmpeg-58");
+                     dependencies.add("avplugin-ffmpeg-59");
+                     dependencies.add("avplugin-ffmpeg-60");
++                    dependencies.add("avplugin-ffmpeg-61");
+                 }
+                 if (PlatformUtil.isMac()) {
+                     dependencies.add("fxplugins");
+diff --git a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
+index 22c8be9300..38bae197fe 100644
+--- a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
++++ b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
+@@ -146,7 +146,7 @@
+ // For ffmpeg (libavcodec-ffmpeg.so)
+ static const int AVCODEC_FFMPEG_EXPLICIT_VERSIONS[] = { 56 };
+ // For libav or ffmpeg (libavcodec.so)
+-static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60 };
++static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60, 61 };
+ 
+ /*
+  * Callback passed to dl_iterate_phdr(): finds the path of
+diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
+index 60fa7b631c..f49ad56e1e 100644
+--- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
++++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
+@@ -1,5 +1,5 @@
+ /*
+- * Copyright (c) 2010, 2022, Oracle and/or its affiliates. All rights reserved.
++ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
+  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
+  *
+  * This code is free software; you can redistribute it and/or modify it
+@@ -53,5 +53,13 @@
+ // Not required since 58 and removed in 59
+ #define NO_REGISTER_ALL        (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(59,0,0))
+ 
++// Do not use reordered_opaque to pass PTS. Use AVPacket.pts/AVFrame.pts instead.
++// reordered_opaque is removed since 61.
++#define NO_REORDERED_OPAQUE    (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
++
++// Use AVCodecContext.frame_num instead of AVCodecContext.frame_number. They same
++// except frame_num is 64-bit and frame_number is 32-bit. Since 61.
++#define USE_FRAME_NUM          (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
++
+ #endif  /* AVDEFINES_H */
+ 
+diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
+index c9fa787e63..8a5cd78f2d 100644
+--- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
++++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
+@@ -554,7 +554,11 @@
+     if (ret < 0)
+         return FALSE;
+ 
++#if NO_REORDERED_OPAQUE
++    decoder->dest_frame->pts = base->frame->pts;
++#else // NO_REORDERED_OPAQUE
+     decoder->dest_frame->reordered_opaque = base->frame->reordered_opaque;
++#endif // NO_REORDERED_OPAQUE
+ 
+     return TRUE;
+ }
+@@ -679,7 +683,7 @@
+     GstMapInfo     info2;
+     gboolean       unmap_buf = FALSE;
+     gboolean       set_frame_values = TRUE;
+-    int64_t        reordered_opaque = AV_NOPTS_VALUE;
++    int64_t        pts = AV_NOPTS_VALUE;
+     unsigned int   out_buf_size = 0;
+     gboolean       copy_error = FALSE;
+     uint8_t*       data0 = NULL;
+@@ -711,10 +715,17 @@
+         if (av_new_packet(&decoder->packet, info.size) == 0)
+         {
+             memcpy(decoder->packet.data, info.data, info.size);
++#if NO_REORDERED_OPAQUE
++            if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
++                decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
++            else
++                decoder->packet.pts = AV_NOPTS_VALUE;
++#else // NO_REORDERED_OPAQUE
+             if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
+                 base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
+             else
+                 base->context->reordered_opaque = AV_NOPTS_VALUE;
++#endif // NO_REORDERED_OPAQUE
+ #if USE_SEND_RECEIVE
+             num_dec = avcodec_send_packet(base->context, &decoder->packet);
+             if (num_dec == 0)
+@@ -746,10 +757,17 @@
+         av_init_packet(&decoder->packet);
+         decoder->packet.data = info.data;
+         decoder->packet.size = info.size;
++#if NO_REORDERED_OPAQUE
++        if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
++            decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
++        else
++            decoder->packet.pts = AV_NOPTS_VALUE;
++#else // NO_REORDERED_OPAQUE
+         if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
+             base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
+         else
+             base->context->reordered_opaque = AV_NOPTS_VALUE;
++#endif // NO_REORDERED_OPAQUE
+ 
+ #if USE_SEND_RECEIVE
+         num_dec = avcodec_send_packet(base->context, &decoder->packet);
+@@ -796,7 +814,11 @@
+                     goto _exit;
+                 }
+ 
+-                reordered_opaque = decoder->dest_frame->reordered_opaque;
++#if NO_REORDERED_OPAQUE
++                pts = decoder->dest_frame->pts;
++#else // NO_REORDERED_OPAQUE
++                pts = decoder->dest_frame->reordered_opaque;
++#endif // NO_REORDERED_OPAQUE
+                 data0 = decoder->dest_frame->data[0];
+                 data1 = decoder->dest_frame->data[1];
+                 data2 = decoder->dest_frame->data[2];
+@@ -806,7 +828,11 @@
+ 
+             if (set_frame_values)
+             {
+-                reordered_opaque = base->frame->reordered_opaque;
++#if NO_REORDERED_OPAQUE
++                pts = base->frame->pts;
++#else // NO_REORDERED_OPAQUE
++                pts = base->frame->reordered_opaque;
++#endif // NO_REORDERED_OPAQUE
+                 data0 = base->frame->data[0];
+                 data1 = base->frame->data[1];
+                 data2 = base->frame->data[2];
+@@ -825,10 +851,14 @@
+             }
+             else
+             {
++#if USE_FRAME_NUM
++                GST_BUFFER_OFFSET(outbuf) = base->context->frame_num;
++#else // USE_FRAME_NUM
+                 GST_BUFFER_OFFSET(outbuf) = base->context->frame_number;
+-                if (reordered_opaque != AV_NOPTS_VALUE)
++#endif // USE_FRAME_NUM
++                if (pts != AV_NOPTS_VALUE)
+                 {
+-                    GST_BUFFER_TIMESTAMP(outbuf) = reordered_opaque;
++                    GST_BUFFER_TIMESTAMP(outbuf) = pts;
+                     GST_BUFFER_DURATION(outbuf) = GST_BUFFER_DURATION(buf); // Duration for video usually same
+                 }
+ 
diff --git a/pkgs/development/compilers/openjdk/openjfx/21/source.json b/pkgs/development/compilers/openjdk/openjfx/21/source.json
new file mode 100644
index 000000000000..adecaa605bcc
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/21/source.json
@@ -0,0 +1,6 @@
+{
+  "hash": "sha256-7z0GIbkQwG9mXY9dssaicqaKpMo3FkNEpyAvkswoQQ4=",
+  "owner": "openjdk",
+  "repo": "jfx21u",
+  "rev": "21.0.3-ga"
+}
diff --git a/pkgs/development/compilers/openjdk/openjfx/23/default.nix b/pkgs/development/compilers/openjdk/openjfx/23/default.nix
deleted file mode 100644
index 70677e247646..000000000000
--- a/pkgs/development/compilers/openjdk/openjfx/23/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{ stdenv
-, lib
-, pkgs
-, fetchFromGitHub
-, fetchpatch2
-, writeText
-, openjdk23_headless
-, gradle
-, pkg-config
-, perl
-, cmake
-, gperf
-, gtk2
-, gtk3
-, libXtst
-, libXxf86vm
-, glib
-, alsa-lib
-, ffmpeg
-, python3
-, ruby
-, withMedia ? true
-, withWebKit ? false
-}:
-
-let
-  pname = "openjfx-modular-sdk";
-  major = "23";
-  update = "";
-  build = "-ga";
-  repover = "${major}${update}${build}";
-  jdk = openjdk23_headless;
-
-in stdenv.mkDerivation {
-  inherit pname;
-  version = "${major}${update}${build}";
-
-  src = fetchFromGitHub {
-    owner = "openjdk";
-    repo = "jfx23u";
-    rev = repover;
-    hash = "sha256-a/ev91Rq7D3z9O56ZZQCgvvbfj5GBt5Lonow2NH3s/E=";
-  };
-
-  patches = [
-    # 8338701: Provide media support for libavcodec version 61
-    # <https://github.com/openjdk/jfx23u/pull/18>
-    (fetchpatch2 {
-      url = "https://github.com/openjdk/jfx23u/commit/aba60fda1c82f00e8e685107592305c403a31287.patch?full_index=1";
-      hash = "sha256-+aRhTwi4VQthAq1SH1jxPl0mTosNMKoTY52jm+jiKso=";
-    })
-  ];
-
-  buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsa-lib ffmpeg ];
-  nativeBuildInputs = [ gradle perl pkg-config cmake gperf python3 ruby ];
-
-  dontUseCmakeConfigure = true;
-
-  config = writeText "gradle.properties" ''
-    CONF = Release
-    JDK_HOME = ${jdk.home}
-    COMPILE_MEDIA = ${lib.boolToString withMedia}
-    COMPILE_WEBKIT = ${lib.boolToString withWebKit}
-  '';
-
-  postPatch = ''
-    ln -s $config gradle.properties
-  '';
-
-  mitmCache = gradle.fetchDeps {
-    attrPath = "openjfx${major}";
-    pkg = pkgs."openjfx${major}".override { withWebKit = true; };
-    data = ./deps.json;
-  };
-
-  __darwinAllowLocalNetworking = true;
-
-  preBuild = ''
-    export NUMBER_OF_PROCESSORS=$NIX_BUILD_CORES
-    export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
-  '';
-
-  enableParallelBuilding = false;
-
-  gradleBuildTask = "sdk";
-
-  installPhase = ''
-    cp -r build/modular-sdk $out
-  '';
-
-  stripDebugList = [ "." ];
-
-  postFixup = ''
-    # Remove references to bootstrap.
-    export openjdkOutPath='${jdk.outPath}'
-    find "$out" -name \*.so | while read lib; do
-      new_refs="$(patchelf --print-rpath "$lib" | perl -pe 's,:?\Q$ENV{openjdkOutPath}\E[^:]*,,')"
-      patchelf --set-rpath "$new_refs" "$lib"
-    done
-  '';
-
-  disallowedReferences = [ jdk gradle.jdk ];
-
-  meta = with lib; {
-    homepage = "https://openjdk.org/projects/openjfx/";
-    license = licenses.gpl2Classpath;
-    description = "Next-generation Java client toolkit";
-    maintainers = with maintainers; [ abbradar ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/compilers/openjdk/openjfx/23/source.json b/pkgs/development/compilers/openjdk/openjfx/23/source.json
new file mode 100644
index 000000000000..a67cd0f370f1
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/23/source.json
@@ -0,0 +1,6 @@
+{
+  "hash": "sha256-a/ev91Rq7D3z9O56ZZQCgvvbfj5GBt5Lonow2NH3s/E=",
+  "owner": "openjdk",
+  "repo": "jfx23u",
+  "rev": "23-ga"
+}
diff --git a/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-6-support-jfx11.patch b/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-6-support-jfx11.patch
deleted file mode 100644
index 2d75ecb9562a..000000000000
--- a/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-6-support-jfx11.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-Backported from <https://github.com/openjdk/jfx/pull/1259>.
-
-Original author: Alexander Matveev <alexander.matveev@oracle.com>
-
-diff --git a/build.gradle b/build.gradle
-index 82dc7a7fa9..d1ae3b401f 100644
---- a/build.gradle
-+++ b/build.gradle
-@@ -3342,6 +3342,7 @@
-             media name: "ffmpeg-3.3.3", ext: "tar.gz"
-             media name: "ffmpeg-4.0.2", ext: "tar.gz"
-             media name: "ffmpeg-5.1.2", ext: "tar.gz"
-+            media name: "ffmpeg-6.0", ext: "tar.gz"
-         }
-         implementation project(":base")
-         implementation project(":graphics")
-@@ -3484,7 +3485,7 @@
-             if (t.name == "linux") {
-                 // Pre-defined command line arguments
-                 def cfgCMDArgs = ["sh", "configure"]
--                def commonCfgArgs = ["--enable-shared", "--disable-debug", "--disable-static", "--disable-yasm", "--disable-doc", "--disable-programs", "--disable-everything"]
-+                def commonCfgArgs = ["--enable-shared", "--disable-debug", "--disable-static", "--disable-asm", "--disable-doc", "--disable-programs", "--disable-everything"]
-                 def codecsCfgArgs = ["--enable-decoder=aac,mp3,mp3float,h264", "--enable-parser=aac,h264", "--enable-demuxer=aac,h264,mpegts,mpegtsraw"]
- 
-                 def copyLibAVStubs = {String fromDir, String toDir ->
-@@ -3688,8 +3689,8 @@
-                     doLast {
-                         project.ext.libav = [:]
-                         project.ext.libav.basedir = "${buildDir}/native/linux/ffmpeg"
--                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2" ]
--                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59" ]
-+                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0" ]
-+                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60" ]
- 
-                         libav.versions.each { version ->
-                             def libavDir = "${libav.basedir}/ffmpeg-${version}"
-@@ -3769,7 +3770,7 @@
-                             project.ext.libav.libavffmpeg.versions = [ "56" ]
-                             project.ext.libav.ffmpeg = [:]
-                             project.ext.libav.ffmpeg.basedir = "${buildDir}/native/linux/ffmpeg/ffmpeg"
--                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59" ]
-+                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60" ]
- 
-                             project.ext.libav.versions.each { version ->
-                                 def libavDir = "${project.ext.libav.basedir}-${version}"
-diff --git a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-index 05f98ad3d1..b05bb68341 100644
---- a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-+++ b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-@@ -125,6 +125,7 @@
-                     dependencies.add("avplugin-ffmpeg-57");
-                     dependencies.add("avplugin-ffmpeg-58");
-                     dependencies.add("avplugin-ffmpeg-59");
-+                    dependencies.add("avplugin-ffmpeg-60");
-                 }
-                 if (HostUtils.isMacOSX()) {
-                     dependencies.add("fxplugins");
-diff --git a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-index 9f67de9062..ee64e4bafd 100644
---- a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-+++ b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-@@ -146,7 +146,7 @@
- // For ffmpeg (libavcodec-ffmpeg.so)
- static const int AVCODEC_FFMPEG_EXPLICIT_VERSIONS[] = { 56 };
- // For libav or ffmpeg (libavcodec.so)
--static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59 };
-+static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60 };
- 
- /*
-  * Callback passed to dl_iterate_phdr(): finds the path of
diff --git a/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx11.patch b/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx11.patch
deleted file mode 100644
index edd49ddf4a99..000000000000
--- a/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx11.patch
+++ /dev/null
@@ -1,155 +0,0 @@
-Backported from <https://github.com/openjdk/jfx/pull/1552>.
-
-Original author: Alexander Matveev <alexander.matveev@oracle.com>
-
-diff --git a/build.gradle b/build.gradle
-index d1ae3b401f..848a385f36 100644
---- a/build.gradle
-+++ b/build.gradle
-@@ -3343,6 +3343,7 @@
-             media name: "ffmpeg-4.0.2", ext: "tar.gz"
-             media name: "ffmpeg-5.1.2", ext: "tar.gz"
-             media name: "ffmpeg-6.0", ext: "tar.gz"
-+            media name: "ffmpeg-7.0.2", ext: "tar.gz"
-         }
-         implementation project(":base")
-         implementation project(":graphics")
-@@ -3689,8 +3690,8 @@
-                     doLast {
-                         project.ext.libav = [:]
-                         project.ext.libav.basedir = "${buildDir}/native/linux/ffmpeg"
--                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0" ]
--                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60" ]
-+                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0", "7.0.2" ]
-+                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60", "7.0.2" : "61" ]
- 
-                         libav.versions.each { version ->
-                             def libavDir = "${libav.basedir}/ffmpeg-${version}"
-@@ -3770,7 +3771,7 @@
-                             project.ext.libav.libavffmpeg.versions = [ "56" ]
-                             project.ext.libav.ffmpeg = [:]
-                             project.ext.libav.ffmpeg.basedir = "${buildDir}/native/linux/ffmpeg/ffmpeg"
--                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60" ]
-+                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60", "61" ]
- 
-                             project.ext.libav.versions.each { version ->
-                                 def libavDir = "${project.ext.libav.basedir}-${version}"
-diff --git a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-index b05bb68341..2add519ed4 100644
---- a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-+++ b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-@@ -1,5 +1,5 @@
- /*
-- * Copyright (c) 2010, 2022, Oracle and/or its affiliates. All rights reserved.
-+ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
-  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
-  *
-  * This code is free software; you can redistribute it and/or modify it
-@@ -126,6 +126,7 @@
-                     dependencies.add("avplugin-ffmpeg-58");
-                     dependencies.add("avplugin-ffmpeg-59");
-                     dependencies.add("avplugin-ffmpeg-60");
-+                    dependencies.add("avplugin-ffmpeg-61");
-                 }
-                 if (HostUtils.isMacOSX()) {
-                     dependencies.add("fxplugins");
-diff --git a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-index ee64e4bafd..0204db4250 100644
---- a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-+++ b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-@@ -146,7 +146,7 @@
- // For ffmpeg (libavcodec-ffmpeg.so)
- static const int AVCODEC_FFMPEG_EXPLICIT_VERSIONS[] = { 56 };
- // For libav or ffmpeg (libavcodec.so)
--static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60 };
-+static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60, 61 };
- 
- /*
-  * Callback passed to dl_iterate_phdr(): finds the path of
-diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
-index bb93df5f96..a09b954714 100644
---- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
-+++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
-@@ -1,5 +1,5 @@
- /*
-- * Copyright (c) 2010, 2022, Oracle and/or its affiliates. All rights reserved.
-+ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
-  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
-  *
-  * This code is free software; you can redistribute it and/or modify it
-@@ -50,5 +50,14 @@
- // Do not call avcodec_register_all() and av_register_all()
- // Not required since 58 and removed in 59
- #define NO_REGISTER_ALL        (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(59,0,0))
-+
-+// Do not use reordered_opaque to pass PTS. Use AVPacket.pts/AVFrame.pts instead.
-+// reordered_opaque is removed since 61.
-+#define NO_REORDERED_OPAQUE    (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
-+
-+// Use AVCodecContext.frame_num instead of AVCodecContext.frame_number. They same
-+// except frame_num is 64-bit and frame_number is 32-bit. Since 61.
-+#define USE_FRAME_NUM          (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
-+
- #endif  /* AVDEFINES_H */
- 
-diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
-index fe1f96b9cb..9179ef8b68 100644
---- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
-+++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
-@@ -397,10 +397,17 @@
-         if (av_new_packet(&decoder->packet, info.size) == 0)
-         {
-             memcpy(decoder->packet.data, info.data, info.size);
-+#if NO_REORDERED_OPAQUE
-+            if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-+                decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
-+            else
-+                decoder->packet.pts = AV_NOPTS_VALUE;
-+#else // NO_REORDERED_OPAQUE
-             if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-                 base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
-             else
-                 base->context->reordered_opaque = AV_NOPTS_VALUE;
-+#endif // NO_REORDERED_OPAQUE
- #if USE_SEND_RECEIVE
-             num_dec = avcodec_send_packet(base->context, &decoder->packet);
-             if (num_dec == 0)
-@@ -432,10 +439,17 @@
-         av_init_packet(&decoder->packet);
-         decoder->packet.data = info.data;
-         decoder->packet.size = info.size;
-+#if NO_REORDERED_OPAQUE
-+        if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-+            decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
-+        else
-+            decoder->packet.pts = AV_NOPTS_VALUE;
-+#else // NO_REORDERED_OPAQUE
-         if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-             base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
-         else
-             base->context->reordered_opaque = AV_NOPTS_VALUE;
-+#endif // NO_REORDERED_OPAQUE
- 
- #if USE_SEND_RECEIVE
-         num_dec = avcodec_send_packet(base->context, &decoder->packet);
-@@ -480,10 +494,20 @@
-             }
-             else
-             {
-+#if USE_FRAME_NUM
-+                GST_BUFFER_OFFSET(outbuf) = base->context->frame_num;
-+#else // USE_FRAME_NUM
-                 GST_BUFFER_OFFSET(outbuf) = base->context->frame_number;
-+#endif // USE_FRAME_NUM
-+#if NO_REORDERED_OPAQUE
-+                if (base->frame->pts != AV_NOPTS_VALUE)
-+                {
-+                    GST_BUFFER_TIMESTAMP(outbuf) = base->frame->pts;
-+#else // NO_REORDERED_OPAQUE
-                 if (base->frame->reordered_opaque != AV_NOPTS_VALUE)
-                 {
-                     GST_BUFFER_TIMESTAMP(outbuf) = base->frame->reordered_opaque;
-+#endif // NO_REORDERED_OPAQUE
-                     GST_BUFFER_DURATION(outbuf) = GST_BUFFER_DURATION(buf); // Duration for video usually same
-                 }
- 
diff --git a/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx21.patch b/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx21.patch
deleted file mode 100644
index 3e746b0cab8f..000000000000
--- a/pkgs/development/compilers/openjdk/openjfx/backport-ffmpeg-7-support-jfx21.patch
+++ /dev/null
@@ -1,213 +0,0 @@
-Backported from <https://github.com/openjdk/jfx/pull/1552>.
-
-Original author: Alexander Matveev <alexander.matveev@oracle.com>
-
-diff --git a/build.gradle b/build.gradle
-index f9dbc53076..77856226a6 100644
---- a/build.gradle
-+++ b/build.gradle
-@@ -2946,6 +2946,7 @@
-             media name: "ffmpeg-4.0.2", ext: "tar.gz"
-             media name: "ffmpeg-5.1.2", ext: "tar.gz"
-             media name: "ffmpeg-6.0", ext: "tar.gz"
-+            media name: "ffmpeg-7.0.2", ext: "tar.gz"
-         }
-         implementation project(":base")
-         implementation project(":graphics")
-@@ -3292,8 +3293,8 @@
-                     doLast {
-                         project.ext.libav = [:]
-                         project.ext.libav.basedir = "${buildDir}/native/linux/ffmpeg"
--                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0" ]
--                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60" ]
-+                        project.ext.libav.versions = [ "3.3.3", "4.0.2", "5.1.2", "6.0", "7.0.2" ]
-+                        project.ext.libav.versionmap = [ "3.3.3" : "57", "4.0.2" : "58", "5.1.2" : "59", "6.0" : "60", "7.0.2" : "61" ]
- 
-                         libav.versions.each { version ->
-                             def libavDir = "${libav.basedir}/ffmpeg-${version}"
-@@ -3373,7 +3374,7 @@
-                             project.ext.libav.libavffmpeg.versions = [ "56" ]
-                             project.ext.libav.ffmpeg = [:]
-                             project.ext.libav.ffmpeg.basedir = "${buildDir}/native/linux/ffmpeg/ffmpeg"
--                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60" ]
-+                            project.ext.libav.ffmpeg.versions = [ "57", "58", "59", "60", "61" ]
- 
-                             project.ext.libav.versions.each { version ->
-                                 def libavDir = "${project.ext.libav.basedir}-${version}"
-diff --git a/gradle/verification-metadata.xml b/gradle/verification-metadata.xml
-index 887b9d100c..a10610b0f5 100644
---- a/gradle/verification-metadata.xml
-+++ b/gradle/verification-metadata.xml
-@@ -28,6 +28,11 @@
-             <sha256 value="f4ccf961403752c93961927715f524576d1f4dd02cd76d8c76aed3bbe6686656" origin="Generated by Gradle"/>
-          </artifact>
-       </component>
-+      <component group="" name="ffmpeg-7.0.2" version="">
-+         <artifact name="ffmpeg-7.0.2-.tar.gz">
-+            <sha256 value="1233b3a93dd7517cc3c56b72a67f64041c044848d981e3deff4bebffa25f1054" origin="Generated by Gradle"/>
-+         </artifact>
-+      </component>
-       <component group="" name="icu4c-73_1-data-bin-l" version="">
-          <artifact name="icu4c-73_1-data-bin-l-.zip">
-             <sha256 value="4038298ee02a0c38917185ef8ff4ebde9c8b552c777fd03e4df6c6b4b1825e20" origin="Generated by Gradle"/>
-diff --git a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-index 097004bd17..0c2ae1ddbc 100644
---- a/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-+++ b/modules/javafx.media/src/main/java/com/sun/media/jfxmediaimpl/NativeMediaManager.java
-@@ -1,5 +1,5 @@
- /*
-- * Copyright (c) 2010, 2023, Oracle and/or its affiliates. All rights reserved.
-+ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
-  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
-  *
-  * This code is free software; you can redistribute it and/or modify it
-@@ -127,6 +127,7 @@
-                     dependencies.add("avplugin-ffmpeg-58");
-                     dependencies.add("avplugin-ffmpeg-59");
-                     dependencies.add("avplugin-ffmpeg-60");
-+                    dependencies.add("avplugin-ffmpeg-61");
-                 }
-                 if (PlatformUtil.isMac()) {
-                     dependencies.add("fxplugins");
-diff --git a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-index 22c8be9300..38bae197fe 100644
---- a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-+++ b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
-@@ -146,7 +146,7 @@
- // For ffmpeg (libavcodec-ffmpeg.so)
- static const int AVCODEC_FFMPEG_EXPLICIT_VERSIONS[] = { 56 };
- // For libav or ffmpeg (libavcodec.so)
--static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60 };
-+static const int AVCODEC_EXPLICIT_VERSIONS[] = { 57, 58, 59, 60, 61 };
- 
- /*
-  * Callback passed to dl_iterate_phdr(): finds the path of
-diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
-index 60fa7b631c..f49ad56e1e 100644
---- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
-+++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/avdefines.h
-@@ -1,5 +1,5 @@
- /*
-- * Copyright (c) 2010, 2022, Oracle and/or its affiliates. All rights reserved.
-+ * Copyright (c) 2010, 2024, Oracle and/or its affiliates. All rights reserved.
-  * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
-  *
-  * This code is free software; you can redistribute it and/or modify it
-@@ -53,5 +53,13 @@
- // Not required since 58 and removed in 59
- #define NO_REGISTER_ALL        (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(59,0,0))
- 
-+// Do not use reordered_opaque to pass PTS. Use AVPacket.pts/AVFrame.pts instead.
-+// reordered_opaque is removed since 61.
-+#define NO_REORDERED_OPAQUE    (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
-+
-+// Use AVCodecContext.frame_num instead of AVCodecContext.frame_number. They same
-+// except frame_num is 64-bit and frame_number is 32-bit. Since 61.
-+#define USE_FRAME_NUM          (LIBAVCODEC_VERSION_INT >= AV_VERSION_INT(61,0,0))
-+
- #endif  /* AVDEFINES_H */
- 
-diff --git a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
-index c9fa787e63..8a5cd78f2d 100644
---- a/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
-+++ b/modules/javafx.media/src/main/native/gstreamer/plugins/av/videodecoder.c
-@@ -554,7 +554,11 @@
-     if (ret < 0)
-         return FALSE;
- 
-+#if NO_REORDERED_OPAQUE
-+    decoder->dest_frame->pts = base->frame->pts;
-+#else // NO_REORDERED_OPAQUE
-     decoder->dest_frame->reordered_opaque = base->frame->reordered_opaque;
-+#endif // NO_REORDERED_OPAQUE
- 
-     return TRUE;
- }
-@@ -679,7 +683,7 @@
-     GstMapInfo     info2;
-     gboolean       unmap_buf = FALSE;
-     gboolean       set_frame_values = TRUE;
--    int64_t        reordered_opaque = AV_NOPTS_VALUE;
-+    int64_t        pts = AV_NOPTS_VALUE;
-     unsigned int   out_buf_size = 0;
-     gboolean       copy_error = FALSE;
-     uint8_t*       data0 = NULL;
-@@ -711,10 +715,17 @@
-         if (av_new_packet(&decoder->packet, info.size) == 0)
-         {
-             memcpy(decoder->packet.data, info.data, info.size);
-+#if NO_REORDERED_OPAQUE
-+            if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-+                decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
-+            else
-+                decoder->packet.pts = AV_NOPTS_VALUE;
-+#else // NO_REORDERED_OPAQUE
-             if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-                 base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
-             else
-                 base->context->reordered_opaque = AV_NOPTS_VALUE;
-+#endif // NO_REORDERED_OPAQUE
- #if USE_SEND_RECEIVE
-             num_dec = avcodec_send_packet(base->context, &decoder->packet);
-             if (num_dec == 0)
-@@ -746,10 +757,17 @@
-         av_init_packet(&decoder->packet);
-         decoder->packet.data = info.data;
-         decoder->packet.size = info.size;
-+#if NO_REORDERED_OPAQUE
-+        if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-+            decoder->packet.pts = (int64_t)GST_BUFFER_TIMESTAMP(buf);
-+        else
-+            decoder->packet.pts = AV_NOPTS_VALUE;
-+#else // NO_REORDERED_OPAQUE
-         if (GST_BUFFER_TIMESTAMP_IS_VALID(buf))
-             base->context->reordered_opaque = GST_BUFFER_TIMESTAMP(buf);
-         else
-             base->context->reordered_opaque = AV_NOPTS_VALUE;
-+#endif // NO_REORDERED_OPAQUE
- 
- #if USE_SEND_RECEIVE
-         num_dec = avcodec_send_packet(base->context, &decoder->packet);
-@@ -796,7 +814,11 @@
-                     goto _exit;
-                 }
- 
--                reordered_opaque = decoder->dest_frame->reordered_opaque;
-+#if NO_REORDERED_OPAQUE
-+                pts = decoder->dest_frame->pts;
-+#else // NO_REORDERED_OPAQUE
-+                pts = decoder->dest_frame->reordered_opaque;
-+#endif // NO_REORDERED_OPAQUE
-                 data0 = decoder->dest_frame->data[0];
-                 data1 = decoder->dest_frame->data[1];
-                 data2 = decoder->dest_frame->data[2];
-@@ -806,7 +828,11 @@
- 
-             if (set_frame_values)
-             {
--                reordered_opaque = base->frame->reordered_opaque;
-+#if NO_REORDERED_OPAQUE
-+                pts = base->frame->pts;
-+#else // NO_REORDERED_OPAQUE
-+                pts = base->frame->reordered_opaque;
-+#endif // NO_REORDERED_OPAQUE
-                 data0 = base->frame->data[0];
-                 data1 = base->frame->data[1];
-                 data2 = base->frame->data[2];
-@@ -825,10 +851,14 @@
-             }
-             else
-             {
-+#if USE_FRAME_NUM
-+                GST_BUFFER_OFFSET(outbuf) = base->context->frame_num;
-+#else // USE_FRAME_NUM
-                 GST_BUFFER_OFFSET(outbuf) = base->context->frame_number;
--                if (reordered_opaque != AV_NOPTS_VALUE)
-+#endif // USE_FRAME_NUM
-+                if (pts != AV_NOPTS_VALUE)
-                 {
--                    GST_BUFFER_TIMESTAMP(outbuf) = reordered_opaque;
-+                    GST_BUFFER_TIMESTAMP(outbuf) = pts;
-                     GST_BUFFER_DURATION(outbuf) = GST_BUFFER_DURATION(buf); // Duration for video usually same
-                 }
- 
diff --git a/pkgs/development/compilers/openjdk/openjfx/generic.nix b/pkgs/development/compilers/openjdk/openjfx/generic.nix
index 94de7c0e575c..e2cd6ced4f8c 100644
--- a/pkgs/development/compilers/openjdk/openjfx/generic.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/generic.nix
@@ -1,16 +1,22 @@
 {
-  stdenv,
+  featureVersion ? "17",
+
   lib,
+  stdenv,
   pkgs,
+
   fetchFromGitHub,
   fetchpatch2,
-  writeText,
-  openjdk23_headless,
+
   gradle,
-  pkg-config,
+  gradle_7,
   perl,
+  pkg-config,
   cmake,
   gperf,
+  python3,
+  ruby,
+
   gtk2,
   gtk3,
   libXtst,
@@ -18,39 +24,73 @@
   glib,
   alsa-lib,
   ffmpeg,
-  python3,
-  ruby,
+  ffmpeg-headless,
+
+  writeText,
+
   withMedia ? true,
   withWebKit ? false,
+
+  jdk17_headless,
+  jdk21_headless,
+  jdk23_headless,
+  jdk-bootstrap ?
+    {
+      "17" = jdk17_headless;
+      "21" = jdk21_headless;
+      "23" = jdk23_headless;
+    }
+    .${featureVersion},
 }:
 
 let
-  pname = "openjfx-modular-sdk";
-  major = "23";
-  update = "";
-  build = "-ga";
-  repover = "${major}${update}${build}";
-  jdk = openjdk23_headless;
+  sourceFile = ./. + "/${featureVersion}/source.json";
+  sourceInfo = lib.importJSON sourceFile;
 
+  atLeast21 = lib.versionAtLeast featureVersion "21";
+  atLeast23 = lib.versionAtLeast featureVersion "23";
+
+  gradle_openjfx = if atLeast23 then gradle else gradle_7;
 in
+
+assert lib.assertMsg (lib.pathExists sourceFile)
+  "OpenJFX ${featureVersion} is not a supported version";
+
 stdenv.mkDerivation {
-  inherit pname;
-  version = "${major}${update}${build}";
-
-  src = fetchFromGitHub {
-    owner = "openjdk";
-    repo = "jfx23u";
-    rev = repover;
-    hash = "sha256-a/ev91Rq7D3z9O56ZZQCgvvbfj5GBt5Lonow2NH3s/E=";
-  };
+  pname = "openjfx-modular-sdk";
+  version = lib.removePrefix "refs/tags/" sourceInfo.rev;
+
+  # TODO: Tighten up after update scripts are run.
+  src = fetchFromGitHub sourceInfo;
+
+  patches =
+    if featureVersion == "23" then
+      [
+        # 8338701: Provide media support for libavcodec version 61
+        # <https://github.com/openjdk/jfx23u/pull/18>
+        (fetchpatch2 {
+          url = "https://github.com/openjdk/jfx23u/commit/aba60fda1c82f00e8e685107592305c403a31287.patch?full_index=1";
+          hash = "sha256-+aRhTwi4VQthAq1SH1jxPl0mTosNMKoTY52jm+jiKso=";
+        })
+      ]
+    else if atLeast21 then
+      [
+        ./21/patches/backport-ffmpeg-7-support-jfx21.patch
+      ]
+    else
+      [
+        ./17/patches/backport-ffmpeg-6-support-jfx11.patch
+        ./17/patches/backport-ffmpeg-7-support-jfx11.patch
+      ];
 
-  patches = [
-    # 8338701: Provide media support for libavcodec version 61
-    # <https://github.com/openjdk/jfx23u/pull/18>
-    (fetchpatch2 {
-      url = "https://github.com/openjdk/jfx23u/commit/aba60fda1c82f00e8e685107592305c403a31287.patch?full_index=1";
-      hash = "sha256-+aRhTwi4VQthAq1SH1jxPl0mTosNMKoTY52jm+jiKso=";
-    })
+  nativeBuildInputs = [
+    gradle_openjfx
+    perl
+    pkg-config
+    cmake
+    gperf
+    python3
+    ruby
   ];
 
   buildInputs = [
@@ -60,57 +100,61 @@ stdenv.mkDerivation {
     libXxf86vm
     glib
     alsa-lib
-    ffmpeg
-  ];
-  nativeBuildInputs = [
-    gradle
-    perl
-    pkg-config
-    cmake
-    gperf
-    python3
-    ruby
+    (if atLeast21 then ffmpeg else ffmpeg-headless)
   ];
 
-  dontUseCmakeConfigure = true;
+  mitmCache = gradle_openjfx.fetchDeps {
+    attrPath = "openjfx${featureVersion}";
+    pkg = pkgs."openjfx${featureVersion}".override { withWebKit = true; };
+    data = ./. + "/${featureVersion}/deps.json";
+  };
+
+  gradleBuildTask = "sdk";
+
+  stripDebugList = [ "." ];
+
+  enableParallelBuilding = false;
 
-  config = writeText "gradle.properties" ''
+  __darwinAllowLocalNetworking = true;
+
+  env.config = writeText "gradle.properties" ''
     CONF = Release
-    JDK_HOME = ${jdk.home}
+    JDK_HOME = ${jdk-bootstrap.home}
     COMPILE_MEDIA = ${lib.boolToString withMedia}
     COMPILE_WEBKIT = ${lib.boolToString withWebKit}
   '';
 
-  postPatch = ''
-    ln -s $config gradle.properties
-  '';
+  dontUseCmakeConfigure = true;
 
-  mitmCache = gradle.fetchDeps {
-    attrPath = "openjfx${major}";
-    pkg = pkgs."openjfx${major}".override { withWebKit = true; };
-    data = ./deps.json;
-  };
+  postPatch =
+    lib.optionalString (!atLeast23) ''
+      # Add missing includes for gcc-13 for webkit build:
+      sed -e '1i #include <cstdio>' \
+        -i modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/Heap.cpp \
+           modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/IsoSharedPageInlines.h
 
-  __darwinAllowLocalNetworking = true;
+    ''
+    + lib.optionalString (!atLeast21) ''
+      substituteInPlace modules/javafx.web/src/main/native/Source/JavaScriptCore/offlineasm/parser.rb \
+        --replace-fail "File.exists?" "File.exist?"
+
+    ''
+    + ''
+      ln -s $config gradle.properties
+    '';
 
   preBuild = ''
     export NUMBER_OF_PROCESSORS=$NIX_BUILD_CORES
     export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
   '';
 
-  enableParallelBuilding = false;
-
-  gradleBuildTask = "sdk";
-
   installPhase = ''
     cp -r build/modular-sdk $out
   '';
 
-  stripDebugList = [ "." ];
-
   postFixup = ''
     # Remove references to bootstrap.
-    export openjdkOutPath='${jdk.outPath}'
+    export openjdkOutPath='${jdk-bootstrap.outPath}'
     find "$out" -name \*.so | while read lib; do
       new_refs="$(patchelf --print-rpath "$lib" | perl -pe 's,:?\Q$ENV{openjdkOutPath}\E[^:]*,,')"
       patchelf --set-rpath "$new_refs" "$lib"
@@ -118,15 +162,15 @@ stdenv.mkDerivation {
   '';
 
   disallowedReferences = [
-    jdk
-    gradle.jdk
+    jdk-bootstrap
+    gradle_openjfx.jdk
   ];
 
-  meta = with lib; {
-    homepage = "https://openjdk.org/projects/openjfx/";
-    license = licenses.gpl2Classpath;
+  meta = {
     description = "Next-generation Java client toolkit";
-    maintainers = with maintainers; [ abbradar ];
-    platforms = platforms.unix;
+    homepage = "https://openjdk.org/projects/openjfx/";
+    license = lib.licenses.gpl2Classpath;
+    maintainers = with lib.maintainers; [ abbradar ];
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 7c270d134cfb..edcd30c45970 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -3,9 +3,9 @@
 with pkgs;
 
 let
-  openjfx17 = callPackage ../development/compilers/openjdk/openjfx/17 { };
-  openjfx21 = callPackage ../development/compilers/openjdk/openjfx/21 { };
-  openjfx23 = callPackage ../development/compilers/openjdk/openjfx/23 { };
+  openjfx17 = callPackage ../development/compilers/openjdk/openjfx/generic.nix { featureVersion = "17"; };
+  openjfx21 = callPackage ../development/compilers/openjdk/openjfx/generic.nix { featureVerison = "21"; };
+  openjfx23 = callPackage ../development/compilers/openjdk/openjfx/generic.nix { featureVersion = "23"; };
 
 in {
   inherit openjfx17 openjfx21 openjfx23;
