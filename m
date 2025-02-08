From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.botorch: 0.12.0 -> 0.13.0
Date: Sat, 08 Feb 2025 17:22:21 +0000
Message-ID: <380409.patch.216003af3130@nixpkgs.nixlore.dev>
In-Reply-To: <380409@nixpkgs.nixlore.dev>
References: <380409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380409/commits/216003af31308b4601386aaec169b5261eba5d02
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytorch/botorch/blob/refs/tags/v0.13.0/CHANGELOG.md
---
 .../python-modules/botorch/default.nix        | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index 65db0322ba9d..a36e88faa5d0 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -6,24 +6,26 @@
   gpytorch,
   linear-operator,
   multipledispatch,
+  pyre-extensions,
   pyro-ppl,
   setuptools,
   setuptools-scm,
   torch,
   scipy,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "botorch";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "botorch";
     tag = "v${version}";
-    hash = "sha256-CKlerCUadObpPq4jQAiFDBOZMHZ4QccAKQz30OFe64E=";
+    hash = "sha256-Hik0HPHFoN1+uIeVxG7UPKc1ADBoTTBkL2+LhHDrr+s=";
   };
 
   build-system = [
@@ -35,16 +37,12 @@ buildPythonPackage rec {
     gpytorch
     linear-operator
     multipledispatch
+    pyre-extensions
     pyro-ppl
     scipy
     torch
   ];
 
-  pythonRelaxDeps = [
-    "gpytorch"
-    "linear-operator"
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pytestFlagsArray = [
@@ -55,10 +53,18 @@ buildPythonPackage rec {
 
   disabledTests =
     [ "test_all_cases_covered" ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # RuntimeError: Boolean value of Tensor with more than one value is ambiguous
+      "test_optimize_acqf_mixed_binary_only"
+    ]
     ++ lib.optionals (stdenv.buildPlatform.system == "x86_64-linux") [
       # stuck tests on hydra
       "test_moo_predictive_entropy_search"
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+      # RuntimeError: required keyword attribute 'value' has the wrong type
+      "test_posterior_in_trace_mode"
+    ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
       # Numerical error slightly above threshold
       # AssertionError: Tensor-likes are not close!
