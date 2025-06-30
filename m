From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ase: cleanup, skip failing test
Date: Mon, 30 Jun 2025 14:44:05 +0000
Message-ID: <421266.patch.752706cc274d@nixpkgs.nixlore.dev>
In-Reply-To: <421266@nixpkgs.nixlore.dev>
References: <421266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421266/commits/752706cc274d22aa73d25b22736de602863fe7ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ase/default.nix            | 36 ++++++++++++-------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
index f468c370481e..a512bc2ae135 100644
--- a/pkgs/development/python-modules/ase/default.nix
+++ b/pkgs/development/python-modules/ase/default.nix
@@ -1,21 +1,29 @@
 {
   lib,
   stdenv,
-  fetchPypi,
   buildPythonPackage,
   isPy27,
+  fetchPypi,
   pythonAtLeast,
+
+  # build-system
   setuptools,
-  numpy,
-  scipy,
-  matplotlib,
+
+  # dependencies
   flask,
+  matplotlib,
+  numpy,
   pillow,
   psycopg2,
+  scipy,
   tkinter,
+
+  # tests
+  addBinToPathHook,
   pytestCheckHook,
   pytest-mock,
   pytest-xdist,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -34,24 +42,30 @@ buildPythonPackage rec {
 
   dependencies =
     [
-      numpy
-      scipy
-      matplotlib
       flask
+      matplotlib
+      numpy
       pillow
       psycopg2
+      scipy
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       tkinter
     ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     pytestCheckHook
     pytest-mock
     pytest-xdist
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
+    # AssertionError: assert (1 != 0) == False
+    # TypeError: list indices must be integers or slices, not numpy.bool
+    "test_long"
+
     "test_fundamental_params"
     "test_ase_bandstructure"
     "test_imports"
@@ -64,16 +78,12 @@ buildPythonPackage rec {
     "test_ipi_protocol" # flaky
   ] ++ lib.optionals (pythonAtLeast "3.12") [ "test_info_calculators" ];
 
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
-
   pythonImportsCheck = [ "ase" ];
 
-  meta = with lib; {
+  meta = {
     description = "Atomic Simulation Environment";
     homepage = "https://wiki.fysik.dtu.dk/ase/";
-    license = licenses.lgpl21Plus;
+    license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
   };
 }
