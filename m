From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.moderngl-window: 2.4.6 -> 3.0.0
Date: Sat, 30 Nov 2024 10:20:25 +0000
Message-ID: <360362.patch.1f506d83a563@nixpkgs.nixlore.dev>
In-Reply-To: <360362@nixpkgs.nixlore.dev>
References: <360362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360362/commits/1f506d83a5634f205cb7610e523d852a7914271a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moderngl/moderngl_window/compare/refs/tags/2.4.6...3.0.0

Changelog: https://github.com/moderngl/moderngl-window/blob/3.0.0/CHANGELOG.md
---
 .../moderngl-window/default.nix               | 44 ++++++++++---------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl-window/default.nix b/pkgs/development/python-modules/moderngl-window/default.nix
index 073c99026b9a..98f091927bdb 100644
--- a/pkgs/development/python-modules/moderngl-window/default.nix
+++ b/pkgs/development/python-modules/moderngl-window/default.nix
@@ -3,49 +3,53 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  glfw,
-  mesa,
+
+  # dependencies
   moderngl,
   numpy,
   pillow,
-  pygame,
   pyglet,
-  pyqt5,
-  pyrr,
+  pyglm,
+
+  # optional-dependencies
+  trimesh,
+  scipy,
+  glfw,
+  pygame,
   pysdl2,
   pyside2,
-  pythonOlder,
-  scipy,
-  trimesh,
+  pyqt5,
+
+  mesa,
 }:
 
 buildPythonPackage rec {
   pname = "moderngl-window";
-  version = "2.4.6";
+  version = "3.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "moderngl";
     repo = "moderngl_window";
     rev = "refs/tags/${version}";
-    hash = "sha256-zTygSXU/vQZaFCuHbRBpO9/BYYA2UOid+wvhyc2bWMI=";
+    hash = "sha256-V6QQCQcSSEt11+Xv6HtWZSH+/nPFRZZK1ThQJipIT0M=";
   };
 
   pythonRelaxDeps = [ "pillow" ];
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
-    numpy
+  dependencies = [
     moderngl
-    pyglet
+    numpy
     pillow
-    pyrr
+    pyglet
+    pyglm
   ];
 
   optional-dependencies = {
@@ -65,12 +69,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "moderngl_window" ];
 
-  meta = with lib; {
+  meta = {
     description = "Cross platform helper library for ModernGL making window creation and resource loading simple";
     homepage = "https://github.com/moderngl/moderngl-window";
     changelog = "https://github.com/moderngl/moderngl-window/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ c0deaddict ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ c0deaddict ];
     inherit (mesa.meta) platforms;
     broken = stdenv.hostPlatform.isDarwin;
   };
