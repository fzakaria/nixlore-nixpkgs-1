From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.vector: clean and fix
Date: Fri, 02 Aug 2024 22:22:10 +0000
Message-ID: <331865.patch.e210e620be7a@nixpkgs.nixlore.dev>
In-Reply-To: <331865@nixpkgs.nixlore.dev>
References: <331865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331865/commits/e210e620be7a40ac4b5e3b4d2444cc0d6b516439
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vector/default.nix         | 49 +++++++++++++------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
index f0ebd1f62128..ad5efb0c8105 100644
--- a/pkgs/development/python-modules/vector/default.nix
+++ b/pkgs/development/python-modules/vector/default.nix
@@ -1,58 +1,77 @@
 {
   lib,
-  awkward,
   buildPythonPackage,
-  fetchPypi,
+  pythonOlder,
+  fetchFromGitHub,
+
+  # build-system
   hatch-vcs,
   hatchling,
-  numba,
+
+  # dependencies
   numpy,
-  notebook,
   packaging,
+
+  # checks
+  awkward,
+  dask-awkward,
+  notebook,
+  numba,
   papermill,
   pytestCheckHook,
-  pythonOlder,
+  sympy,
+
+  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "vector";
   version = "1.4.1";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Fa74kRVg2x6j/6nb1UFNDsV1pQSiw/I+pFFwoYmURm4=";
+  src = fetchFromGitHub {
+    owner = "scikit-hep";
+    repo = "vector";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ckwJgh5aWFTwoEBVmKukdk+cmQeOuecLiYD2EcuELGw=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatch-vcs
     hatchling
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     packaging
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     awkward
+    dask-awkward
     notebook
     numba
     papermill
     pytestCheckHook
+    sympy
   ];
 
   pythonImportsCheck = [ "vector" ];
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
+    # AssertionError: assert 2.1073424255447017e-08 == 0.0
+    "test_issue_463"
+  ];
+
+  meta = {
     description = "Library for 2D, 3D, and Lorentz vectors, especially arrays of vectors, to solve common physics problems in a NumPy-like way";
     homepage = "https://github.com/scikit-hep/vector";
     changelog = "https://github.com/scikit-hep/vector/releases/tag/v${version}";
-    license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ veprbl ];
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ veprbl ];
   };
 }
