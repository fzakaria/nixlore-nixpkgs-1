From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensordict: 0.7.1 -> 0.7.2
Date: Thu, 27 Feb 2025 14:23:55 +0000
Message-ID: <385563.patch.01444d700dac@nixpkgs.nixlore.dev>
In-Reply-To: <385563@nixpkgs.nixlore.dev>
References: <385563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385563/commits/01444d700dac69715a6092051b8277d08dbb5fe0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/refs/tags/v0.7.1...v0.7.2

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.7.2
---
 .../python-modules/tensordict/default.nix     | 41 +++++--------------
 1 file changed, 10 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index e9754a0a7817..29c92e118b36 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -13,7 +13,7 @@
   orjson,
   packaging,
 
-  # checks
+  # tests
   h5py,
   pytestCheckHook,
 
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "tensordict";
-  version = "0.7.1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${version}";
-    hash = "sha256-tUm1uV9k/IDlR3y/e1aIlU1bjDeh2+zdJdxu8Z9x3es=";
+    hash = "sha256-ZDfRvfyBashU4kIoo8JX/EoCv4tpDOyggOlpdVCudT8=";
   };
 
   build-system = [
@@ -57,35 +57,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests =
-    [
-      # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tensordict/tensorclass.pyi
-      "test_tensorclass_instance_methods"
-      "test_tensorclass_stub_methods"
-
-      # Hangs forever
-      "test_copy_onto"
-
-      # EOFError (MPI related)
-      # AssertionError: assert tensor(False)
-      # +  where tensor(False) = <built-in method all of Tensor object at 0x7ffe49bf87d0>()
-      "test_mp"
-
-      # torch._dynamo.exc.InternalTorchDynamoError: RuntimeError: to_module requires TORCHDYNAMO_INLINE_INBUILT_NN_MODULES to be set.
-      "test_functional"
+  disabledTests = [
+    # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tensordict/tensorclass.pyi
+    "test_tensorclass_instance_methods"
+    "test_tensorclass_stub_methods"
 
-      # hangs forever on some CPUs
-      "test_map_iter_interrupt_early"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
-      # RuntimeError: internal error
-      "test_add_scale_sequence"
-      "test_modules"
-      "test_setattr"
-
-      # _queue.Empty errors in multiprocessing tests
-      "test_isend"
-    ];
+    # hangs forever on some CPUs
+    "test_map_iter_interrupt_early"
+  ];
 
   disabledTestPaths =
     [
