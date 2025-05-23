From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.onnxmltools: cleanup, fix build
Date: Fri, 23 May 2025 15:11:53 +0000
Message-ID: <410199.patch.a7158d09dcd7@nixpkgs.nixlore.dev>
In-Reply-To: <410199@nixpkgs.nixlore.dev>
References: <410199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410199/commits/a7158d09dcd706dd56e11811e1579e8233c31aea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnxmltools/default.nix    | 30 +++++++++++++++----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/onnxmltools/default.nix b/pkgs/development/python-modules/onnxmltools/default.nix
index 6458a8323b77..350cea07a6d0 100644
--- a/pkgs/development/python-modules/onnxmltools/default.nix
+++ b/pkgs/development/python-modules/onnxmltools/default.nix
@@ -2,10 +2,16 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   numpy,
   onnx,
   skl2onnx,
-  # native check inputs
+
+  # tests
   pytestCheckHook,
   pandas,
   xgboost,
@@ -18,7 +24,7 @@
 buildPythonPackage rec {
   pname = "onnxmltools";
   version = "1.13";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onnx";
@@ -27,7 +33,18 @@ buildPythonPackage rec {
     hash = "sha256-uNd7N7/FgX8zaJp8ouvftwGqGqas8lZRXFmjpS+t2B4=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace onnxmltools/proto/__init__.py \
+      --replace-fail \
+        "from onnx.helper import split_complex_to_pairs" \
+        "from onnx.helper import _split_complex_to_pairs as split_complex_to_pairs"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     numpy
     onnx
     skl2onnx
@@ -51,10 +68,11 @@ buildPythonPackage rec {
     # h20
   ];
 
-  meta = with lib; {
+  meta = {
     description = "ONNXMLTools enables conversion of models to ONNX";
     homepage = "https://github.com/onnx/onnxmltools";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
+    changelog = "https://github.com/onnx/onnxmltools/blob/v${version}/CHANGELOGS.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
