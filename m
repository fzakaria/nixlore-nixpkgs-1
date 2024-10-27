From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.easyocr: use opencv-python-headless
Date: Sun, 27 Oct 2024 17:31:24 +0000
Message-ID: <351712.patch.a15122931b76@nixpkgs.nixlore.dev>
In-Reply-To: <351712@nixpkgs.nixlore.dev>
References: <351712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351712/commits/a15122931b76ea891ef0bbea289fbb2381f94a4f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easyocr/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/easyocr/default.nix b/pkgs/development/python-modules/easyocr/default.nix
index a1ff17f2b360..6babbe500e1c 100644
--- a/pkgs/development/python-modules/easyocr/default.nix
+++ b/pkgs/development/python-modules/easyocr/default.nix
@@ -5,7 +5,7 @@
   hdf5,
   numpy,
   onnx,
-  opencv4,
+  opencv-python-headless,
   pillow,
   pyaml,
   pyclipper,
@@ -34,14 +34,13 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace requirements.txt \
-      --replace "opencv-python-headless" "" \
       --replace "ninja" ""
   '';
 
   propagatedBuildInputs = [
     hdf5
     numpy
-    opencv4
+    opencv-python-headless
     pillow
     pyaml
     pyclipper
