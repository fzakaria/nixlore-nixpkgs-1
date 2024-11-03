From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] python312Packages.imagecorruptions: use opencv-python
Date: Sun, 03 Nov 2024 00:15:41 +0000
Message-ID: <353249.patch.1be0b8ceee9a@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/1be0b8ceee9af915697ae6d6424ebb3a72931c02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/imagecorruptions/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/imagecorruptions/default.nix b/pkgs/development/python-modules/imagecorruptions/default.nix
index fa92484160e1..280770b8a63e 100644
--- a/pkgs/development/python-modules/imagecorruptions/default.nix
+++ b/pkgs/development/python-modules/imagecorruptions/default.nix
@@ -5,7 +5,7 @@
   numpy,
   scikit-image,
   lib,
-  opencv4,
+  opencv-python,
 }:
 
 buildPythonPackage rec {
@@ -18,14 +18,12 @@ buildPythonPackage rec {
     sha256 = "044e173f24d5934899bdbf3596bfbec917e8083e507eed583ab217abebbe084d";
   };
 
-  pythonRemoveDeps = [ "opencv-python" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
     numpy
     scikit-image
-    opencv4
+    opencv-python
   ];
 
   doCheck = false;
