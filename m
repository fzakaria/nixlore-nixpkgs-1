From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] napari: refactor
Date: Thu, 09 May 2024 15:57:11 +0000
Message-ID: <310365.patch.003b8ad60f74@nixpkgs.nixlore.dev>
In-Reply-To: <310365@nixpkgs.nixlore.dev>
References: <310365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310365/commits/003b8ad60f7493c36497ae7adf95595acae1bc82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari/default.nix         | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 0bccb016570c..60812edd2801 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -1,7 +1,6 @@
 { lib
-, mkDerivationWith
-, appdirs
 , app-model
+, appdirs
 , buildPythonPackage
 , cachey
 , certifi
@@ -11,21 +10,23 @@
 , imageio
 , jsonschema
 , magicgui
+, mkDerivationWith
 , napari-console
 , napari-npe2
 , napari-svg
 , numpydoc
+, pandas
+, pillow
 , pint
 , psutil
 , pydantic
 , pyopengl
-, pillow
 , pythonOlder
 , pyyaml
 , scikit-image
 , scipy
+, setuptools
 , setuptools-scm
-, sphinx
 , superqt
 , tifffile
 , toolz
@@ -39,26 +40,28 @@
 mkDerivationWith buildPythonPackage rec {
   pname = "napari";
   version = "0.4.19.post1";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "napari";
-    repo = pname;
+    repo = "napari";
     rev = "refs/tags/v${version}";
     hash = "sha256-qw5WdFPySNkmm+dNu+hqsmr+csBpHnSl9bMpb4nKEqI=";
   };
 
   postPatch = ''
     substituteInPlace setup.cfg \
-      --replace "scikit-image>=0.19.1" "scikit-image" \
-      --replace "sphinx<5" "sphinx" \
-      --replace "vispy>=0.11.0,<0.12" "vispy"
+      --replace-fail "scikit-image[data]>=0.19.1" "scikit-image"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
+    setuptools
     setuptools-scm
+  ];
+
+  nativeBuildInputs = [
     wrapQtAppsHook
   ];
 
@@ -76,15 +79,15 @@ mkDerivationWith buildPythonPackage rec {
     napari-npe2
     napari-svg
     numpydoc
-    pint
+    pandas
     pillow
+    pint
     psutil
     pydantic
     pyopengl
     pyyaml
     scikit-image
     scipy
-    sphinx
     superqt
     tifffile
     toolz
