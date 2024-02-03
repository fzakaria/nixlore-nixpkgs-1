From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] ffmpeg: add withTwolame option
Date: Sat, 03 Feb 2024 22:57:39 +0000
Message-ID: <286171.patch.6e5de549e7d7@nixpkgs.nixlore.dev>
In-Reply-To: <286171@nixpkgs.nixlore.dev>
References: <286171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286171/commits/6e5de549e7d7efc217dd1f51427f17fcb560f906
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 67af7cb7cc15..3ace514f64a1 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -99,6 +99,7 @@
 , withTensorflow ? false # Tensorflow dnn backend support
 , withTesseract ? false # Tesseract ocr filter ~1GB
 , withTheora ? withHeadlessDeps # Theora encoder
+, withTwolame ? withFullDeps # MP2 encoding
 , withV4l2 ? withHeadlessDeps && !stdenv.isDarwin # Video 4 Linux support
 , withV4l2M2m ? withV4l2
 , withVaapi ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD) # Vaapi hardware acceleration
@@ -292,6 +293,7 @@
 , srt
 , svt-av1
 , tesseract
+, twolame
 , vid-stab
 , vo-amrwbenc
 , vulkan-headers
@@ -577,6 +579,7 @@ stdenv.mkDerivation (finalAttrs: {
     (enableFeature withTensorflow "libtensorflow")
     (enableFeature withTesseract "libtesseract")
     (enableFeature withTheora "libtheora")
+    (enableFeature withTwolame "libtwolame")
     (enableFeature withV4l2 "libv4l2")
     (enableFeature withV4l2M2m "v4l2-m2m")
     (enableFeature withVaapi "vaapi")
@@ -702,6 +705,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals withTensorflow [ libtensorflow ]
   ++ optionals withTesseract [ tesseract ]
   ++ optionals withTheora [ libtheora ]
+  ++ optionals withTwolame [ twolame ]
   ++ optionals withV4l2 [ libv4l ]
   ++ optionals withVaapi [ (if withSmallDeps then libva else libva-minimal) ]
   ++ optionals withVdpau [ libvdpau ]
