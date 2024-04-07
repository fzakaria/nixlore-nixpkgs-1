From: =?utf-8?q?Michal_Min=C3=A1=C5=99?= <mm@michojel.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed orphaned patch
Date: Sun, 07 Apr 2024 17:36:33 +0000
Message-ID: <302394.patch.bd840e2edddc@nixpkgs.nixlore.dev>
In-Reply-To: <302394@nixpkgs.nixlore.dev>
References: <302394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302394/commits/bd840e2edddc887777fa05c6b29ed57d9bd8caf6
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Michal Minář <mm@michojel.cz>
---
 pkgs/applications/misc/megasync/ffmpeg_44.patch | 14 --------------
 1 file changed, 14 deletions(-)
 delete mode 100644 pkgs/applications/misc/megasync/ffmpeg_44.patch

diff --git a/pkgs/applications/misc/megasync/ffmpeg_44.patch b/pkgs/applications/misc/megasync/ffmpeg_44.patch
deleted file mode 100644
index 901635e43f3e..000000000000
--- a/pkgs/applications/misc/megasync/ffmpeg_44.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-Index: megasync-4.6.1.0/src/MEGASync/mega/src/gfx/freeimage.cpp
-===================================================================
---- megasync-4.6.1.0.orig/src/MEGASync/mega/src/gfx/freeimage.cpp
-+++ megasync-4.6.1.0/src/MEGASync/mega/src/gfx/freeimage.cpp
-@@ -253,7 +253,8 @@ bool GfxProcFreeImage::readbitmapFfmpeg(
- 
-     // Force seeking to key frames
-     formatContext->seek2any = false;
--    videoStream->skip_to_keyframe = true;
-+    // no longer exposed in ffmpeg 4.4; the line above should be sufficient
-+    //videoStream->skip_to_keyframe = true;
-     if (decoder->capabilities & CAP_TRUNCATED)
-     {
-         codecContext->flags |= CAP_TRUNCATED;
