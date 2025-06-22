From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffsubsync: update ffmpeg dependency handling and adjust wrapper arguments
Date: Sun, 22 Jun 2025 11:30:27 +0000
Message-ID: <418968.patch.3c1b4354271e@nixpkgs.nixlore.dev>
In-Reply-To: <418968@nixpkgs.nixlore.dev>
References: <418968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418968/commits/3c1b4354271e640af32f4760d24c9ce2b34bcaed
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffsubsync/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
index 227181e043aa..b3940c53a01e 100644
--- a/pkgs/by-name/ff/ffsubsync/package.nix
+++ b/pkgs/by-name/ff/ffsubsync/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  ffmpeg,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -24,7 +25,6 @@ python3.pkgs.buildPythonApplication rec {
     faust-cchardet
     ffmpeg-python
     numpy
-    pkgs.ffmpeg
     pysubs2
     chardet
     rich
@@ -40,6 +40,13 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "ffsubsync" ];
 
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${ffmpeg}/bin"
+  ];
+
   meta = {
     homepage = "https://github.com/smacke/ffsubsync";
     description = "Automagically synchronize subtitles with video";
