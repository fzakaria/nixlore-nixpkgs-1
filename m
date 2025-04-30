From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.loopy: 2024.1 -> 2025.1
Date: Wed, 30 Apr 2025 15:39:42 +0000
Message-ID: <403091.patch.86324024c923@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091/commits/86324024c9235db1b3a2dcad42b9721f2e416dc2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loopy/default.nix          | 90 +++++++++++++------
 1 file changed, 61 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/loopy/default.nix b/pkgs/development/python-modules/loopy/default.nix
index f8833a60ddfb..8fb840487914 100644
--- a/pkgs/development/python-modules/loopy/default.nix
+++ b/pkgs/development/python-modules/loopy/default.nix
@@ -1,69 +1,101 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  codepy,
-  cgen,
-  colorama,
+  pythonOlder,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  pytools,
+  pymbolic,
   genpy,
-  immutables,
+  numpy,
+  cgen,
   islpy,
+  codepy,
+  colorama,
   mako,
-  numpy,
-  pymbolic,
-  pyopencl,
-  pyrsistent,
-  pythonOlder,
-  pytools,
-  setuptools,
+  constantdict,
   typing-extensions,
+
+  # optional-dependencies
+  pyopencl,
+  fparser,
+  ply,
+
+  # check
+  pocl,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "loopy";
-  version = "2024.1";
+  version = "2025.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "loopy";
     tag = "v${version}";
-    hash = "sha256-mU8vXEPR88QpJpzXZlZdDhMtlwIx5YpeYhXU8Vw2T9g=";
+    hash = "sha256-3Ebnje+EBw2Jdp2xLqffWx592OoUrSdRDXQkw6FpEzc=";
     fetchSubmodules = true; # submodule at `loopy/target/c/compyte`
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   dependencies = [
-    codepy
-    cgen
-    colorama
+    pytools
+    pymbolic
     genpy
-    immutables
+    numpy
+    cgen
     islpy
+    codepy
+    colorama
     mako
-    numpy
-    pymbolic
-    pyopencl
-    pyrsistent
-    pytools
+    constantdict
     typing-extensions
   ];
 
-  postConfigure = ''
-    export HOME=$(mktemp -d)
-  '';
+  optional-dependencies = {
+    pyopencl = [
+      pyopencl
+    ];
+    fortran = [
+      fparser
+      ply
+    ];
+  };
 
   pythonImportsCheck = [ "loopy" ];
 
-  # pyopencl._cl.LogicError: clGetPlatformIDs failed: PLATFORM_NOT_FOUND_KHR
-  doCheck = false;
+  nativeCheckInputs = [
+    pocl
+    pytestCheckHook
+  ] ++ optional-dependencies.pyopencl;
+
+  disabledTests = [
+    # Fatal Python error: Illegal instruction on some cpus
+    "test_apps"
+    # test_axpy stuck
+    "test_axpy"
+    # https://github.com/inducer/loopy/issues/718
+    "test_local_parallel_scan"
+    "test_argmax"
+  ];
 
   meta = {
     description = "Code generator for array-based code on CPUs and GPUs";
     homepage = "https://github.com/inducer/loopy";
+    changelog = "https://github.com/inducer/loopy/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tomasajt ];
   };
