From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.ffmpeg-python: add patches for FFmpeg 7
Date: Sun, 04 Aug 2024 00:18:54 +0000
Message-ID: <332111.patch.a67b434df2b2@nixpkgs.nixlore.dev>
In-Reply-To: <332111@nixpkgs.nixlore.dev>
References: <332111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332111/commits/a67b434df2b2c0c8a4ae61f56db650ce3f4c5547
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpeg-python/default.nix   | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
index ee9c19acbd31..c337d64dc7ee 100644
--- a/pkgs/development/python-modules/ffmpeg-python/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-python/default.nix
@@ -7,7 +7,7 @@
   setuptools,
   pytestCheckHook,
   pytest-mock,
-  ffmpeg_4,
+  ffmpeg_7,
 }:
 
 buildPythonPackage {
@@ -25,7 +25,7 @@ buildPythonPackage {
   patches = [
     (substituteAll {
       src = ./ffmpeg-location.patch;
-      ffmpeg = ffmpeg_4;
+      ffmpeg = ffmpeg_7;
     })
 
     # Remove dependency on `future`
@@ -34,6 +34,20 @@ buildPythonPackage {
       url = "https://github.com/kkroening/ffmpeg-python/commit/dce459d39ace25f03edbabdad1735064787568f7.patch?full_index=1";
       hash = "sha256-ZptCFplL88d0p2s741ymHiwyDsDGVFylBJ8FTrZDGMc=";
     })
+
+    # Fix ffmpeg/tests/test_ffmpeg.py: test_pipe() (v1: ignore duplicate frames)
+    # https://github.com/kkroening/ffmpeg-python/pull/726
+    (fetchpatch2 {
+      url = "https://github.com/kkroening/ffmpeg-python/commit/557ed8e81ff48c5931c9249ec4aae525347ecf85.patch?full_index=1";
+      hash = "sha256-XrL9yLaBg1tu63OYZauEb/4Ghp2zHtiF6vB+1YYbv1Y=";
+    })
+
+    # Fix `test__probe` on FFmpeg 7
+    # https://github.com/kkroening/ffmpeg-python/pull/848
+    (fetchpatch2 {
+      url = "https://github.com/kkroening/ffmpeg-python/commit/eeaa83398ba1d4e5b470196f7d4c7ca4ba9e8ddf.patch?full_index=1";
+      hash = "sha256-/qxez4RF/RPRr9nA+wp+XB49L3VNgnMwMQhFD2NwijU=";
+    })
   ];
 
   build-system = [ setuptools ];
