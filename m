From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yt-dlp: relax requests constraint
Date: Tue, 02 Jul 2024 08:22:58 +0000
Message-ID: <323973.patch.982b4a1a2a95@nixpkgs.nixlore.dev>
In-Reply-To: <323973@nixpkgs.nixlore.dev>
References: <323973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323973/commits/982b4a1a2a957b8eb6ff0b8a4119fab9e0fec17d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yt-dlp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
index 151e9c575185..3ac98bdc2838 100644
--- a/pkgs/tools/misc/yt-dlp/default.nix
+++ b/pkgs/tools/misc/yt-dlp/default.nix
@@ -10,6 +10,7 @@
 , pycryptodomex
 , websockets
 , mutagen
+, pythonRelaxDepsHook
 , requests
 , secretstorage
 , urllib3
@@ -36,6 +37,7 @@ buildPythonPackage rec {
 
   build-system = [
     hatchling
+    pythonRelaxDepsHook
   ];
 
   dependencies = [
@@ -49,6 +51,8 @@ buildPythonPackage rec {
     websockets
   ];
 
+  pythonRelaxDeps = [ "requests" ];
+
   # Ensure these utilities are available in $PATH:
   # - ffmpeg: post-processing & transcoding support
   # - rtmpdump: download files over RTMP
