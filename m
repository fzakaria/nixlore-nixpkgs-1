From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ffmpeg_7: remove obsolete macOS 10.12 SDK patch
Date: Fri, 25 Oct 2024 14:39:10 +0000
Message-ID: <351188.patch.2f31fd064f92@nixpkgs.nixlore.dev>
In-Reply-To: <351188@nixpkgs.nixlore.dev>
References: <351188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351188/commits/2f31fd064f926b1f6534fe9d1ac134fc243ec591
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...tion.m-macOS-SDK-10.12-compatibility.patch | 25 -------------------
 pkgs/development/libraries/ffmpeg/generic.nix |  1 -
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/development/libraries/ffmpeg/0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch

diff --git a/pkgs/development/libraries/ffmpeg/0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch b/pkgs/development/libraries/ffmpeg/0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch
deleted file mode 100644
index 60004b1766ca..000000000000
--- a/pkgs/development/libraries/ffmpeg/0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From a804dd05351716b1fd9a7c2b7ed636613edd9c0f Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Fri, 21 Jun 2024 18:59:49 +0000
-Subject: [PATCH] avfoundation.m: macOS SDK 10.12 compatibility
-
----
- libavdevice/avfoundation.m | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/libavdevice/avfoundation.m b/libavdevice/avfoundation.m
-index d9b17ccdae..2a1f66d751 100644
---- a/libavdevice/avfoundation.m
-+++ b/libavdevice/avfoundation.m
-@@ -762,7 +762,7 @@ static int get_audio_config(AVFormatContext *s)
-     return 0;
- }
- 
--static NSArray* getDevicesWithMediaType(AVMediaType mediaType) {
-+static NSArray* getDevicesWithMediaType(NSString * mediaType) {
- #if ((TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 100000) || (TARGET_OS_OSX && __MAC_OS_X_VERSION_MIN_REQUIRED >= 101500))
-     NSMutableArray *deviceTypes = nil;
-     if (mediaType == AVMediaTypeVideo) {
--- 
-2.44.0
-
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 53d2c700317f..52104529e162 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -455,7 +455,6 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ]
     ++ optionals (lib.versionAtLeast version "7.1") [
-      ./0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch
       ./fix-fate-ffmpeg-spec-disposition-7.1.patch
 
       # Expose a private API for Chromium / Qt WebEngine.
