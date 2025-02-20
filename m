From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mathutils: fix on python 3.13
Date: Thu, 20 Feb 2025 17:05:08 +0000
Message-ID: <383701.patch.09db5cce97a0@nixpkgs.nixlore.dev>
In-Reply-To: <383701@nixpkgs.nixlore.dev>
References: <383701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383701/commits/09db5cce97a07a784af60d9b520ec0f82df47444
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mathutils/default.nix       | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
index 13604f3d4cf7..8703e0104cd8 100644
--- a/pkgs/development/python-modules/mathutils/default.nix
+++ b/pkgs/development/python-modules/mathutils/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
+  pythonAtLeast,
 
   # build-system
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "mathutils";
   version = "3.3.0";
   pyproject = true;
@@ -19,16 +20,23 @@ buildPythonPackage rec {
     hash = "sha256-c28kt2ADw4wHNLN0CBPcJU/kqm6g679QRaICk4WwaBc=";
   };
 
+  # error: implicit declaration of function ‘_PyLong_AsInt’; did you mean ‘PyLong_AsInt’? [-Wimplicit-function-declaration]
+  # https://github.com/python/cpython/issues/108444
+  postPatch = lib.optionalString (pythonAtLeast "3.13") ''
+    substituteInPlace src/generic/py_capi_utils.{c,h} \
+      --replace-fail "_PyLong_AsInt" "PyLong_AsInt"
+  '';
+
   build-system = [
     setuptools
   ];
 
   pythonImportsCheck = [ "mathutils" ];
 
-  meta = with lib; {
-    description = "A general math utilities library providing Matrix, Vector, Quaternion, Euler and Color classes, written in C for speed";
+  meta = {
+    description = "General math utilities library providing Matrix, Vector, Quaternion, Euler and Color classes, written in C for speed";
     homepage = "https://gitlab.com/ideasman42/blender-mathutils";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ autra ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ autra ];
   };
 }
