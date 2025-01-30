From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.diffusers: 0.31.0 -> 0.32.2
Date: Thu, 30 Jan 2025 12:49:23 +0000
Message-ID: <377962.patch.da0bfe019161@nixpkgs.nixlore.dev>
In-Reply-To: <377962@nixpkgs.nixlore.dev>
References: <377962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377962/commits/da0bfe019161fc0324839bde33bbd43e43e56991
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/diffusers/compare/refs/tags/v0.31.0...v0.32.2

Changelog: https://github.com/huggingface/diffusers/releases/tag/v0.32.2
---
 .../python-modules/diffusers/default.nix      | 43 ++++++++++++-------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 5d71a3b96d37..fbbef49f567a 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -1,10 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
-  writeText,
+
+  #  build-system
   setuptools,
+
+  # dependencies
   filelock,
   huggingface-hub,
   importlib-metadata,
@@ -13,6 +15,7 @@
   regex,
   requests,
   safetensors,
+
   # optional dependencies
   accelerate,
   datasets,
@@ -24,7 +27,9 @@
   protobuf,
   tensorboard,
   torch,
-  # test dependencies
+
+  # tests
+  writeText,
   parameterized,
   pytest-timeout,
   pytest-xdist,
@@ -40,16 +45,14 @@
 
 buildPythonPackage rec {
   pname = "diffusers";
-  version = "0.31.0";
+  version = "0.32.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "diffusers";
     tag = "v${version}";
-    hash = "sha256-5Kav5ZcSYLYH2ojGRFAGyyK7NC8Ny99odVPSpVI4atU=";
+    hash = "sha256-TwmII38EA0Vux+Jh39pTAA6r+FRNuKHQWOOqsEe2Z+E=";
   };
 
   build-system = [ setuptools ];
@@ -90,8 +93,6 @@ buildPythonPackage rec {
   # it takes a few hours
   doCheck = false;
 
-  passthru.tests.pytest = diffusers.overridePythonAttrs { doCheck = true; };
-
   nativeCheckInputs = [
     parameterized
     pytest-timeout
@@ -102,7 +103,7 @@ buildPythonPackage rec {
     sentencepiece
     torchsde
     transformers
-  ] ++ optional-dependencies.torch;
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   preCheck =
     let
@@ -128,7 +129,7 @@ buildPythonPackage rec {
       '';
     in
     ''
-      export HOME=$TMPDIR
+      export HOME=$(mktemp -d)
       cat ${conftestSkipNetworkErrors} >> tests/conftest.py
     '';
 
@@ -139,22 +140,32 @@ buildPythonPackage rec {
       # depends on current working directory
       "test_deprecate_stacklevel"
       # fails due to precision of floating point numbers
+      "test_full_loop_no_noise"
       "test_model_cpu_offload_forward_pass"
       # tries to run ruff which we have intentionally removed from nativeCheckInputs
       "test_is_copy_consistent"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.12") [
 
+      # Require unpackaged torchao:
+      # importlib.metadata.PackageNotFoundError: No package metadata was found for torchao
+      "test_load_attn_procs_raise_warning"
+      "test_save_attn_procs_raise_warning"
+      "test_save_load_lora_adapter_0"
+      "test_save_load_lora_adapter_1"
+      "test_wrong_adapter_name_raises_error"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
       # RuntimeError: Dynamo is not supported on Python 3.12+
       "test_from_save_pretrained_dynamo"
     ];
 
-  meta = with lib; {
+  passthru.tests.pytest = diffusers.overridePythonAttrs { doCheck = true; };
+
+  meta = {
     description = "State-of-the-art diffusion models for image and audio generation in PyTorch";
     mainProgram = "diffusers-cli";
     homepage = "https://github.com/huggingface/diffusers";
     changelog = "https://github.com/huggingface/diffusers/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ natsukium ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
   };
 }
