From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.timm: 1.0.14 -> 1.0.15
Date: Sun, 23 Feb 2025 12:01:38 +0000
Message-ID: <384498.patch.a9825be69712@nixpkgs.nixlore.dev>
In-Reply-To: <384498@nixpkgs.nixlore.dev>
References: <384498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384498/commits/a9825be69712767e4424ea481de18b792ed764c7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/refs/tags/v1.0.14...v1.0.15

Changelog: https://github.com/huggingface/pytorch-image-models/blob/v1.0.15/README.md#whats-new
---
 .../python-modules/timm/default.nix           | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index a70d1f503723..a514235bcdf6 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -13,22 +14,23 @@
   torch,
   torchvision,
 
-  # checks
+  # tests
   expecttest,
   pytestCheckHook,
   pytest-timeout,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "timm";
-  version = "1.0.14";
+  version = "1.0.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${version}";
-    hash = "sha256-mQd4xsKuAKj77lG6r14iHrkaBclRmBwICXuHs7pQoGI=";
+    hash = "sha256-TXc+D8GRrO46q88fOH44ZHKOGnCdP47ipEcobnGTxWU=";
   };
 
   build-system = [ pdm-backend ];
@@ -49,16 +51,26 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests" ];
 
+  disabledTests =
+    lib.optionals
+      (
+        # RuntimeError: Dynamo is not supported on Python 3.13+
+        (pythonAtLeast "3.13")
+
+        # torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
+        # CppCompileError: C++ compile error
+        # OpenMP support not found.
+        || stdenv.hostPlatform.isDarwin
+      )
+      [
+        "test_kron"
+      ];
+
   disabledTestPaths = [
     # Takes too long and also tries to download models
     "tests/test_models.py"
   ];
 
-  disabledTests = [
-    # AttributeError: 'Lookahead' object has no attribute '_optimizer_step_pre...
-    "test_lookahead"
-  ];
-
   pythonImportsCheck = [
     "timm"
     "timm.data"
