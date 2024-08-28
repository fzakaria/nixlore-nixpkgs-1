From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffmpeg-normalize: 1.26.1 -> 1.28.3
Date: Wed, 28 Aug 2024 09:04:38 +0000
Message-ID: <337903.patch.a13fdb476bff@nixpkgs.nixlore.dev>
In-Reply-To: <337903@nixpkgs.nixlore.dev>
References: <337903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337903/commits/a13fdb476bff39b6977af22a5a925a1ca127967a
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/ffmpeg-normalize/default.nix        | 32 +++++++++++--------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/video/ffmpeg-normalize/default.nix b/pkgs/applications/video/ffmpeg-normalize/default.nix
index 9a5e4f64d497..bcfc78b66e9c 100644
--- a/pkgs/applications/video/ffmpeg-normalize/default.nix
+++ b/pkgs/applications/video/ffmpeg-normalize/default.nix
@@ -1,30 +1,36 @@
-{ lib
-, buildPythonApplication
-, fetchPypi
-, ffmpeg
-, ffmpeg-progress-yield
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  ffmpeg,
 }:
-
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "ffmpeg-normalize";
-  version = "1.26.1";
+  version = "1.28.3";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-OwREpfWaP0tdAjMGjGpVIAQn8rlTTjSfT+0t5g/2yjQ=";
+    hash = "sha256-8wNPuVRQRQpFK6opgwqdKYMYmAFRqq8p/T5V9kC8QaY=";
   };
 
-  propagatedBuildInputs = [ ffmpeg ffmpeg-progress-yield ];
+  propagatedBuildInputs = [
+    ffmpeg
+    python3Packages.ffmpeg-progress-yield
+  ];
+  dependencies = with python3Packages; [ colorlog ];
 
   checkPhase = ''
     $out/bin/ffmpeg-normalize --help > /dev/null
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Normalize audio via ffmpeg";
     homepage = "https://github.com/slhck/ffmpeg-normalize";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ prusnak ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      prusnak
+    ];
     mainProgram = "ffmpeg-normalize";
   };
 }
