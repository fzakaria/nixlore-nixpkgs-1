From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.contourpy: fix cross build
Date: Tue, 31 Dec 2024 11:28:25 +0000
Message-ID: <369631.patch.e71af63875c8@nixpkgs.nixlore.dev>
In-Reply-To: <369631@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631/commits/e71af63875c8b49219c7100cbdafd794fa3df131
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/contourpy/default.nix           | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
index de2f96a8a93d..c6fdbfe5373b 100644
--- a/pkgs/development/python-modules/contourpy/default.nix
+++ b/pkgs/development/python-modules/contourpy/default.nix
@@ -1,13 +1,16 @@
 {
   lib,
+  buildPackages,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  python3,
 
   # build
   meson,
   meson-python,
   ninja,
+  nukeReferences,
   pybind11,
 
   # propagates
@@ -21,7 +24,9 @@
   # tests
   matplotlib,
   pillow,
+  pytest-xdist,
   pytestCheckHook,
+  wurlitzer,
 }:
 
 let
@@ -42,6 +47,7 @@ let
     nativeBuildInputs = [
       meson
       ninja
+      nukeReferences
       pybind11
     ];
 
@@ -63,6 +69,8 @@ let
       matplotlib
       pillow
       pytestCheckHook
+      pytest-xdist
+      wurlitzer
     ];
 
     passthru.tests = {
@@ -73,6 +81,12 @@ let
 
     pythonImportsCheck = [ "contourpy" ];
 
+    # remove references to buildPackages.python3, which is not allowed for cross builds.
+    preFixup = ''
+      nuke-refs -e "${buildPackages.python3}" \
+        $out/${python3.sitePackages}/contourpy/util/{_build_config.py,__pycache__/_build_config.*}
+    '';
+
     meta = with lib; {
       changelog = "https://github.com/contourpy/contourpy/releases/tag/v${version}";
       description = "Python library for calculating contours in 2D quadrilateral grids";
