From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tensordict: 0.6.2 -> 0.7.0
Date: Mon, 21 Oct 2024 16:40:51 +0000
Message-ID: <350282.patch.db5ba327e1a4@nixpkgs.nixlore.dev>
In-Reply-To: <350282@nixpkgs.nixlore.dev>
References: <350282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350282/commits/db5ba327e1a49b98ae2e347246b23b8a8452dfda
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pytorch/tensordict/compare/refs/tags/v0.6.2...v0.7.0

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.7.0
---
 .../python-modules/tensordict/default.nix     | 32 ++++++++++---------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index 2f68c637ede6..391142bc00f5 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -1,18 +1,17 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
   setuptools,
   torch,
-  which,
 
   # dependencies
   cloudpickle,
   numpy,
   orjson,
+  packaging,
 
   # checks
   h5py,
@@ -23,28 +22,26 @@
 
 buildPythonPackage rec {
   pname = "tensordict";
-  version = "0.6.2";
+  version = "0.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${version}";
-    hash = "sha256-dsbpk0O5Gs5WUfi3ENqHdpy4rWoBjm1i44+ycp0jDJ0=";
+    hash = "sha256-KbCNBFewMx4kaWMoV+zREj6XTZiwmR4/I3zpf55wuOQ=";
   };
 
   build-system = [
     setuptools
     torch
-    which
   ];
 
   dependencies = [
     cloudpickle
     numpy
     orjson
+    packaging
     torch
   ];
 
@@ -62,6 +59,10 @@ buildPythonPackage rec {
 
   disabledTests =
     [
+      # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tensordict/tensorclass.pyi
+      "test_tensorclass_instance_methods"
+      "test_tensorclass_stub_methods"
+
       # Hangs forever
       "test_copy_onto"
 
@@ -86,14 +87,15 @@ buildPythonPackage rec {
       "test_isend"
     ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
-    # OpenMP support not found.
-    "test/test_compile.py"
-
-    # ModuleNotFoundError: No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
-    "test/test_distributed.py"
-  ];
+  disabledTestPaths =
+    [
+      # torch._dynamo.exc.Unsupported: Graph break due to unsupported builtin None.ReferenceType.__new__.
+      "test/test_compile.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # ModuleNotFoundError: No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
+      "test/test_distributed.py"
+    ];
 
   meta = {
     description = "Pytorch dedicated tensor container";
