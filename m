From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3{11,12}Packages.torchaudio: pin FFmpeg 6
Date: Thu, 03 Oct 2024 21:13:34 +0000
Message-ID: <346251.patch.7fd2766a189e@nixpkgs.nixlore.dev>
In-Reply-To: <346251@nixpkgs.nixlore.dev>
References: <346251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346251/commits/7fd2766a189e3f7ca03c510790b757050e2dfb84
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is not yet ready for FFmpeg 7.
---
 pkgs/development/python-modules/torchaudio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 760ea740b9f8..63ea30a39f62 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -10,7 +10,7 @@
   ninja,
 
   # buildInputs
-  ffmpeg-full,
+  ffmpeg_6-full,
   pybind11,
   sox,
   torch,
@@ -108,9 +108,9 @@ buildPythonPackage rec {
   FFMPEG_ROOT = symlinkJoin {
     name = "ffmpeg";
     paths = [
-      ffmpeg-full.bin
-      ffmpeg-full.dev
-      ffmpeg-full.lib
+      ffmpeg_6-full.bin
+      ffmpeg_6-full.dev
+      ffmpeg_6-full.lib
     ];
   };
 
@@ -131,7 +131,7 @@ buildPythonPackage rec {
     );
 
   buildInputs = [
-    ffmpeg-full
+    ffmpeg_6-full
     pybind11
     sox
     torch.cxxdev
