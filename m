From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlink: 6.11.0 -> 7.0.0
Date: Wed, 06 Nov 2024 15:27:44 +0000
Message-ID: <354037.patch.6b3108af8521@nixpkgs.nixlore.dev>
In-Reply-To: <354037@nixpkgs.nixlore.dev>
References: <354037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354037/commits/6b3108af8521e9e1f446a4161605acee61508c4f
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/streamlink/streamlink/releases/tag/7.0.0
---
 pkgs/by-name/st/streamlink/ffmpeg-path.patch | 10 +++++-----
 pkgs/by-name/st/streamlink/package.nix       |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/st/streamlink/ffmpeg-path.patch b/pkgs/by-name/st/streamlink/ffmpeg-path.patch
index 6108c53dcf0b..8ebaa03547e0 100644
--- a/pkgs/by-name/st/streamlink/ffmpeg-path.patch
+++ b/pkgs/by-name/st/streamlink/ffmpeg-path.patch
@@ -1,13 +1,13 @@
 diff --git a/src/streamlink/stream/ffmpegmux.py b/src/streamlink/stream/ffmpegmux.py
-index 258b314a..c493e010 100644
+index 136c0b81..2dd00a20 100644
 --- a/src/streamlink/stream/ffmpegmux.py
 +++ b/src/streamlink/stream/ffmpegmux.py
-@@ -80,7 +80,7 @@ class MuxedStream(Stream, Generic[TSubstreams]):
+@@ -83,7 +83,7 @@ class MuxedStream(Stream, Generic[TSubstreams]):
  
  
  class FFMPEGMuxer(StreamIO):
--    __commands__: ClassVar[List[str]] = ["ffmpeg"]
-+    __commands__: ClassVar[List[str]] = ["@ffmpeg@"]
+-    __commands__: ClassVar[list[str]] = ["ffmpeg"]
++    __commands__: ClassVar[list[str]] = ["@ffmpeg@"]
  
+     DEFAULT_LOGLEVEL = "info"
      DEFAULT_OUTPUT_FORMAT = "matroska"
-     DEFAULT_VIDEO_CODEC = "copy"
diff --git a/pkgs/by-name/st/streamlink/package.nix b/pkgs/by-name/st/streamlink/package.nix
index 4b1763d6a337..765a7576dff6 100644
--- a/pkgs/by-name/st/streamlink/package.nix
+++ b/pkgs/by-name/st/streamlink/package.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamlink";
-  version = "6.11.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Vi5ddTyhCeGVYgfeSsJ8M3zmuZ++ftcgO5RRBe1bL4Y=";
+    hash = "sha256-UaQGKGLmeV1pQEbKbnBUnW0TWDxkDRUFlmgEsOA/7/I=";
   };
 
   patches = [
@@ -55,7 +55,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   meta = {
-    changelog = "https://github.com/streamlink/streamlink/raw/${version}/CHANGELOG.md";
+    changelog = "https://streamlink.github.io/changelog.html";
     description = "CLI for extracting streams from various websites to video player of your choosing";
     homepage = "https://streamlink.github.io/";
     longDescription = ''
