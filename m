From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyopencl: 2024.2.6 -> 2024.2.7
Date: Fri, 23 Aug 2024 22:59:14 +0000
Message-ID: <336885.patch.f990b5a9c134@nixpkgs.nixlore.dev>
In-Reply-To: <336885@nixpkgs.nixlore.dev>
References: <336885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336885/commits/f990b5a9c13485feb2eb2163246694eea1495fce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inducer/pyopencl/compare/refs/tags/v2024.2.6...v2024.2.7

Changelog: https://github.com/inducer/pyopencl/releases/tag/v2024.2.7
---
 .../python-modules/pyopencl/default.nix       | 46 +++++++++----------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 0f9e4808cb97..ab6440d0252f 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -12,20 +12,16 @@
   nanobind,
 
   # dependencies
-  appdirs,
-  cffi,
   darwin,
-  decorator,
-  mako,
   numpy,
   ocl-icd,
-  oldest-supported-numpy,
   opencl-headers,
   platformdirs,
   pybind11,
-  pytestCheckHook,
   pytools,
-  six,
+
+  # tests
+  pytestCheckHook,
 }:
 
 let
@@ -33,22 +29,22 @@ let
 in
 buildPythonPackage rec {
   pname = "pyopencl";
-  version = "2024.2.6";
-  format = "pyproject";
+  version = "2024.2.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "pyopencl";
     rev = "refs/tags/v${version}";
-    hash = "sha256-nP7ZAGeRXrjqDRWlc2SDP1hk1fseGeu9Zx0lOp9Pchs=";
+    fetchSubmodules = true;
+    hash = "sha256-VeaEDYnGfMYf9/WqMIZ9g4KounD48eWF3Romt79RMEQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cmake
     nanobind
     ninja
     numpy
-    oldest-supported-numpy
     pathspec
     scikit-build-core
   ];
@@ -60,32 +56,36 @@ buildPythonPackage rec {
     pybind11
   ] ++ os-specific-buildInputs;
 
-  propagatedBuildInputs = [
-    appdirs
-    cffi
-    decorator
-    mako
+  dependencies = [
     numpy
     platformdirs
     pytools
-    six
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  preBuild = ''
+  preCheck = ''
     export HOME=$(mktemp -d)
-    rm -rf pyopencl
+
+    # import from $out
+    rm -r pyopencl
   '';
 
-  # gcc: error: pygpu_language_opencl.cpp: No such file or directory
+  # pyopencl._cl.LogicError: clGetPlatformIDs failed: PLATFORM_NOT_FOUND_KHR
   doCheck = false;
 
-  pythonImportsCheck = [ "pyopencl" ];
+  pythonImportsCheck = [
+    "pyopencl"
+    "pyopencl.array"
+    "pyopencl.cltypes"
+    "pyopencl.elementwise"
+    "pyopencl.tools"
+  ];
 
   meta = with lib; {
+    changelog = "https://github.com/inducer/pyopencl/releases/tag/v${version}";
     description = "Python wrapper for OpenCL";
-    homepage = "https://github.com/pyopencl/pyopencl";
+    homepage = "https://github.com/inducer/pyopencl";
     license = licenses.mit;
   };
 }
