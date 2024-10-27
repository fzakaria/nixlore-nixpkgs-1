From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.easyocr: modernize
Date: Sun, 27 Oct 2024 17:31:27 +0000
Message-ID: <351712.patch.f192fada2667@nixpkgs.nixlore.dev>
In-Reply-To: <351712@nixpkgs.nixlore.dev>
References: <351712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351712/commits/f192fada2667dff0d97ab08749e09c7bd9b81eeb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/easyocr/default.nix        | 36 ++++++++++++++-----
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/easyocr/default.nix b/pkgs/development/python-modules/easyocr/default.nix
index 6babbe500e1c..a75434c018ae 100644
--- a/pkgs/development/python-modules/easyocr/default.nix
+++ b/pkgs/development/python-modules/easyocr/default.nix
@@ -2,9 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   hdf5,
   numpy,
-  onnx,
   opencv-python-headless,
   pillow,
   pyaml,
@@ -16,12 +16,13 @@
   shapely,
   torch,
   torchvision,
+  python,
 }:
 
 buildPythonPackage rec {
   pname = "easyocr";
   version = "1.7.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -32,12 +33,19 @@ buildPythonPackage rec {
     hash = "sha256-9mrAxt2lphYtLW81lGO5SYHsnMnSA/VpHiY2NffD/Js=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "ninja" ""
-  '';
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "torchvision"
+  ];
+
+  pythonRemoveDeps = [
+    "ninja"
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     hdf5
     numpy
     opencv-python-headless
@@ -52,7 +60,19 @@ buildPythonPackage rec {
     torchvision
   ];
 
-  nativeCheckInputs = [ onnx ];
+  checkPhase = ''
+    runHook preCheck
+
+    export HOME="$(mktemp -d)"
+    pushd unit_test
+    ${python.interpreter} run_unit_test.py --easyocr "$out/${python.sitePackages}/easyocr"
+    popd
+
+    runHook postCheck
+  '';
+
+  # downloads detection model from the internet
+  doCheck = false;
 
   pythonImportsCheck = [ "easyocr" ];
 
