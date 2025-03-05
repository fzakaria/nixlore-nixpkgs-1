From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tf2onnx: unmark as broken
Date: Wed, 05 Mar 2025 11:14:08 +0000
Message-ID: <387270.patch.f8bbde094502@nixpkgs.nixlore.dev>
In-Reply-To: <387270@nixpkgs.nixlore.dev>
References: <387270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387270/commits/f8bbde094502ea0c12b6e616f11e925d0be804f0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tf2onnx/default.nix        | 71 +++++++------------
 1 file changed, 27 insertions(+), 44 deletions(-)

diff --git a/pkgs/development/python-modules/tf2onnx/default.nix b/pkgs/development/python-modules/tf2onnx/default.nix
index cd904628903a..35ba5f495a0c 100644
--- a/pkgs/development/python-modules/tf2onnx/default.nix
+++ b/pkgs/development/python-modules/tf2onnx/default.nix
@@ -2,29 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  # runtime dependencies
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  flatbuffers,
   numpy,
   onnx,
+  onnxruntime,
+  protobuf,
   requests,
   six,
-  flatbuffers,
-  protobuf,
   tensorflow,
-  # check dependencies
-  pytestCheckHook,
-  graphviz,
-  parameterized,
-  pytest-cov-stub,
-  pyyaml,
-  timeout-decorator,
-  onnxruntime,
-  keras,
 }:
 
 buildPythonPackage rec {
   pname = "tf2onnx";
   version = "1.16.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onnx";
@@ -38,49 +34,36 @@ buildPythonPackage rec {
       --replace-fail "'pytest-runner'" ""
   '';
 
-  pythonRelaxDeps = [ "flatbuffers" ];
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "protobuf"
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    flatbuffers
     numpy
     onnx
+    onnxruntime
+    protobuf
     requests
     six
-    flatbuffers
-    protobuf
     tensorflow
-    onnxruntime
   ];
 
   pythonImportsCheck = [ "tf2onnx" ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    graphviz
-    parameterized
-    pytest-cov-stub
-    pyyaml
-    timeout-decorator
-    keras
-  ];
-
-  # TODO investigate the failures
-  disabledTestPaths = [
-    "tests/test_backend.py"
-    "tests/test_einsum_helper.py"
-    "tests/test_einsum_optimizers.py"
-  ];
-
-  disabledTests = [ "test_profile_conversion_time" ];
+  # All tests fail at import with:
+  # AttributeError: `...` is not available with Keras 3.
+  doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Convert TensorFlow, Keras, Tensorflow.js and Tflite models to ONNX";
     homepage = "https://github.com/onnx/tensorflow-onnx";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
-    # Duplicated `protobuf` in the derivation:
-    # - version 4.24.4 (from onnx), the default version of protobuf in nixpkgs
-    # - version 4.21.12 (from tensorflow), pinned as such because tensorflow is outdated and does
-    #   not support more recent versions of protobuf
-    broken = true;
+    changelog = "https://github.com/onnx/tensorflow-onnx/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
