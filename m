From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ffmpeg: add avs options
Date: Sat, 24 Aug 2024 13:11:17 +0000
Message-ID: <337010.patch.b923d163ac10@nixpkgs.nixlore.dev>
In-Reply-To: <337010@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010/commits/b923d163ac104b6b6d9b2430be6d4b2ab616b980
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 30f2240d2ca4..d03a8a03e7c8 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -64,6 +64,7 @@
   withCudaNVCC ? withFullDeps && withUnfree && config.cudaSupport,
   withCuvid ? withHeadlessDeps && withNvcodec,
   withDav1d ? withHeadlessDeps, # AV1 decoder (focused on speed and correctness)
+  withDavs2 ? withFullDeps && withGPL, # AVS2 decoder
   withDc1394 ? withFullDeps && !stdenv.hostPlatform.isDarwin, # IIDC-1394 grabbing (ieee 1394)
   withDrm ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD), # libdrm support
   withDvdnav ? withFullDeps && withGPL && lib.versionAtLeast version "7", # needed for DVD demuxing
@@ -137,6 +138,7 @@
   withTensorflow ? false, # Tensorflow dnn backend support (Increases closure size by ~390 MiB)
   withTheora ? withHeadlessDeps, # Theora encoder
   withTwolame ? withFullDeps, # MP2 encoding
+  withUavs3d ? withFullDeps, # AVS3 decoder
   withV4l2 ? withHeadlessDeps && stdenv.hostPlatform.isLinux, # Video 4 Linux support
   withV4l2M2m ? withV4l2,
   withVaapi ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD), # Vaapi hardware acceleration
@@ -153,6 +155,7 @@
   withX264 ? withHeadlessDeps && withGPL, # H.264/AVC encoder
   withX265 ? withHeadlessDeps && withGPL, # H.265/HEVC encoder
   withXavs ? withFullDeps && withGPL, # AVS encoder
+  withXavs2 ? withFullDeps && withGPL, # AVS2 encoder
   withXcb ? withXcbShm || withXcbxfixes || withXcbShape, # X11 grabbing using XCB
   withXcbShape ? withFullDeps, # X11 grabbing shape rendering
   withXcbShm ? withFullDeps, # X11 grabbing shm communication
@@ -243,6 +246,7 @@
   codec2,
   clang,
   dav1d,
+  davs2,
   fdk_aac,
   flite,
   fontconfig,
@@ -328,6 +332,7 @@
   speex,
   srt,
   svt-av1,
+  uavs3d,
   vid-stab,
   vo-amrwbenc,
   vulkan-headers,
@@ -336,6 +341,7 @@
   x264,
   x265,
   xavs,
+  xavs2,
   xevd,
   xeve,
   xvidcore,
@@ -613,6 +619,7 @@ stdenv.mkDerivation (
         (enableFeature withCudaNVCC "cuda-nvcc")
         (enableFeature withCuvid "cuvid")
         (enableFeature withDav1d "libdav1d")
+        (enableFeature withDavs2 "libdavs2")
         (enableFeature withDc1394 "libdc1394")
         (enableFeature withDrm "libdrm")
       ]
@@ -712,6 +719,7 @@ stdenv.mkDerivation (
         (enableFeature withTensorflow "libtensorflow")
         (enableFeature withTheora "libtheora")
         (enableFeature withTwolame "libtwolame")
+        (enableFeature withUavs3d "libuavs3d")
         (enableFeature withV4l2 "libv4l2")
         (enableFeature withV4l2M2m "v4l2-m2m")
         (enableFeature withVaapi "vaapi")
@@ -736,6 +744,7 @@ stdenv.mkDerivation (
         (enableFeature withX264 "libx264")
         (enableFeature withX265 "libx265")
         (enableFeature withXavs "libxavs")
+        (enableFeature withXavs2 "libxavs2")
         (enableFeature withXcb "libxcb")
         (enableFeature withXcbShape "libxcb-shape")
         (enableFeature withXcbShm "libxcb-shm")
@@ -827,6 +836,7 @@ stdenv.mkDerivation (
         cuda_nvcc
       ]
       ++ optionals withDav1d [ dav1d ]
+      ++ optionals withDavs2 [ davs2 ]
       ++ optionals withDc1394 ([ libdc1394 ] ++ (lib.optional stdenv.hostPlatform.isLinux libraw1394))
       ++ optionals withDrm [ libdrm ]
       ++ optionals withDvdnav [ libdvdnav ]
@@ -902,6 +912,7 @@ stdenv.mkDerivation (
       ++ optionals withTensorflow [ libtensorflow ]
       ++ optionals withTheora [ libtheora ]
       ++ optionals withTwolame [ twolame ]
+      ++ optionals withUavs3d [ uavs3d ]
       ++ optionals withV4l2 [ libv4l ]
       ++ optionals withVaapi [ (if withSmallDeps then libva else libva-minimal) ]
       ++ optionals withVdpau [ libvdpau ]
@@ -920,6 +931,7 @@ stdenv.mkDerivation (
       ++ optionals withX264 [ x264 ]
       ++ optionals withX265 [ x265 ]
       ++ optionals withXavs [ xavs ]
+      ++ optionals withXavs2 [ xavs2 ]
       ++ optionals withXcb [ libxcb ]
       ++ optionals withXevd [ xevd ]
       ++ optionals withXeve [ xeve ]
