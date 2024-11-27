From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.keras: enable tests
Date: Wed, 27 Nov 2024 14:23:52 +0000
Message-ID: <359590.patch.3029561a104b@nixpkgs.nixlore.dev>
In-Reply-To: <359590@nixpkgs.nixlore.dev>
References: <359590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359590/commits/3029561a104bc20dc94a13af0b6bafafb25ae7ad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keras/default.nix          | 69 ++++++++++++++++++-
 1 file changed, 67 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 36225c577d01..d33143d829d5 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -18,6 +19,16 @@
   tensorflow,
   pythonAtLeast,
   distutils,
+
+  # tests
+  dm-tree,
+  jax,
+  jaxlib,
+  pandas,
+  pydot,
+  pytestCheckHook,
+  tf-keras,
+  torch,
 }:
 
 buildPythonPackage rec {
@@ -53,8 +64,62 @@ buildPythonPackage rec {
     "keras._tf_keras"
   ];
 
-  # Couldn't get tests working
-  doCheck = false;
+  nativeCheckInputs = [
+    dm-tree
+    jaxlib
+    jax
+    pandas
+    pydot
+    pytestCheckHook
+    tf-keras
+    torch
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  disabledTests =
+    [
+      # Tries to install the package in the sandbox
+      "test_keras_imports"
+
+      # TypeError: this __dict__ descriptor does not support '_DictWrapper' objects
+      "test_reloading_default_saved_model"
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      # AttributeError: module 'numpy' has no attribute 'float128'. Did you mean: 'float16'?
+      "test_spectrogram_error"
+    ];
+
+  disabledTestPaths = [
+    # Datasets are downloaded from the internet
+    "integration_tests/dataset_tests"
+
+    # TypeError: test_custom_fit.<locals>.CustomModel.train_step() missing 1 required positional argument: 'data'
+    "integration_tests/jax_custom_fit_test.py"
+
+    # RuntimeError: Virtual devices cannot be modified after being initialized
+    "integration_tests/tf_distribute_training_test.py"
+
+    # AttributeError: 'CustomModel' object has no attribute 'zero_grad'
+    "integration_tests/torch_custom_fit_test.py"
+
+    # Fails for an unclear reason:
+    # self.assertLen(list(net.parameters()), 2
+    # AssertionError: 0 != 2
+    "integration_tests/torch_workflow_test.py"
+
+    # Most tests require internet access
+    "keras/src/applications/applications_test.py"
+
+    # TypeError: this __dict__ descriptor does not support '_DictWrapper' objects
+    "keras/src/backend/tensorflow/saved_model_test.py"
+    "keras/src/export/export_lib_test.py"
+
+    # KeyError: 'Unable to synchronously open object (bad object header version number)'
+    "keras/src/saving/file_editor_test.py"
+  ];
 
   meta = {
     description = "Multi-backend implementation of the Keras API, with support for TensorFlow, JAX, and PyTorch";
