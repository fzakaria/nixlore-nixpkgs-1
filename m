From: =?utf-8?q?Robert_Sch=C3=BCtz?= <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python312Packages.pyopencl: 2024.2.6 -> 2024.2.7"
Date: Wed, 28 Aug 2024 23:44:14 +0000
Message-ID: <338060.patch.c06b832b85e3@nixpkgs.nixlore.dev>
In-Reply-To: <338060@nixpkgs.nixlore.dev>
References: <338060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338060/commits/c06b832b85e38e584052dbd23aa816ed25cc4029
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopencl/default.nix       | 57 ++++++++++---------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 5c16b8a5960e..0f9e4808cb97 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -1,52 +1,54 @@
 {
   lib,
   stdenv,
-  darwin,
-  ocl-icd,
-  buildPythonPackage,
   fetchFromGitHub,
+  buildPythonPackage,
 
   # build-system
   cmake,
-  nanobind,
-  ninja,
-  numpy,
-  pathspec,
   scikit-build-core,
-
-  # buildInputs
-  opencl-headers,
-  pybind11,
+  pathspec,
+  ninja,
+  nanobind,
 
   # dependencies
+  appdirs,
+  cffi,
+  darwin,
+  decorator,
+  mako,
+  numpy,
+  ocl-icd,
+  oldest-supported-numpy,
+  opencl-headers,
   platformdirs,
-  pytools,
-
-  # checks
+  pybind11,
   pytestCheckHook,
+  pytools,
+  six,
 }:
 
 let
-  os-specific-buildInputs =
-    if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.OpenCL ] else [ ocl-icd ];
+  os-specific-buildInputs = if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.OpenCL ] else [ ocl-icd ];
 in
 buildPythonPackage rec {
   pname = "pyopencl";
-  version = "2024.2.7";
-  pyproject = true;
+  version = "2024.2.6";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "pyopencl";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DfZCtTeN1a1KS2qUU6iztba4opAVC/RUCe/hnkqTbII=";
+    hash = "sha256-nP7ZAGeRXrjqDRWlc2SDP1hk1fseGeu9Zx0lOp9Pchs=";
   };
 
-  build-system = [
+  nativeBuildInputs = [
     cmake
     nanobind
     ninja
     numpy
+    oldest-supported-numpy
     pathspec
     scikit-build-core
   ];
@@ -58,10 +60,15 @@ buildPythonPackage rec {
     pybind11
   ] ++ os-specific-buildInputs;
 
-  dependencies = [
+  propagatedBuildInputs = [
+    appdirs
+    cffi
+    decorator
+    mako
     numpy
     platformdirs
     pytools
+    six
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -76,13 +83,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyopencl" ];
 
-  meta = {
+  meta = with lib; {
     description = "Python wrapper for OpenCL";
     homepage = "https://github.com/pyopencl/pyopencl";
-    changelog = "https://github.com/inducer/pyopencl/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    # ld: symbol(s) not found for architecture arm64
-    broken = stdenv.isDarwin && stdenv.isAarch64;
+    license = licenses.mit;
   };
 }
