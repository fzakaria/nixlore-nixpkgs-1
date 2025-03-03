From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.finetuning-scheduler: disable dynamo tests on python <=3.13
Date: Mon, 03 Mar 2025 11:35:34 +0000
Message-ID: <386687.patch.6365b15e2c3c@nixpkgs.nixlore.dev>
In-Reply-To: <386687@nixpkgs.nixlore.dev>
References: <386687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386687/commits/6365b15e2c3cc61a007e093172e742a08cc7425c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../finetuning-scheduler/default.nix          | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 35a5a3cbe02c..c0993799ae9d 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -1,13 +1,20 @@
 {
-  stdenv,
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  pytorch-lightning,
+  torch,
+
+  # tests
   pythonOlder,
+  pythonAtLeast,
   pytestCheckHook,
-  torch,
-  pytorch-lightning,
 }:
 
 buildPythonPackage rec {
@@ -39,13 +46,18 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
   pytestFlagsArray = [ "tests" ];
   disabledTests =
-    # torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
-    # LoweringException: ImportError: cannot import name 'triton_key' from 'triton.compiler.compiler'
     lib.optionals (pythonOlder "3.12") [
+      # torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
+      # LoweringException: ImportError: cannot import name 'triton_key' from 'triton.compiler.compiler'
       "test_fts_dynamo_enforce_p0"
       "test_fts_dynamo_resume"
       "test_fts_dynamo_intrafit"
     ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # RuntimeError: Dynamo is not supported on Python 3.13+
+      "test_fts_dynamo_enforce_p0"
+      "test_fts_dynamo_resume"
+    ]
     ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
       # slightly exceeds numerical tolerance on aarch64-linux:
       "test_fts_frozen_bn_track_running_stats"
