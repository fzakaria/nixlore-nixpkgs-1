From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.deepdish: fix build
Date: Thu, 02 Jan 2025 10:50:22 +0000
Message-ID: <370182.patch.2eecf15ad777@nixpkgs.nixlore.dev>
In-Reply-To: <370182@nixpkgs.nixlore.dev>
References: <370182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370182/commits/2eecf15ad7776f924f8fc01e329d9bd17fbd6bf5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepdish/default.nix       | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/deepdish/default.nix b/pkgs/development/python-modules/deepdish/default.nix
index 04062db872a7..119defd7ea17 100644
--- a/pkgs/development/python-modules/deepdish/default.nix
+++ b/pkgs/development/python-modules/deepdish/default.nix
@@ -1,7 +1,12 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   numpy,
   scipy,
   tables,
@@ -10,14 +15,23 @@
 buildPythonPackage rec {
   pname = "deepdish";
   version = "0.3.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1wqzwh3y0mjdyba5kfbvlamn561d3afz50zi712c7klkysz3mzva";
+    hash = "sha256-av86vvaTzsNEOPGD8p0aLZhiq6J7uVnU8k1W4AfkH/M=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace deepdish/core.py \
+      --replace-fail "np.ComplexWarning" "np.exceptions.ComplexWarning"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     numpy
     scipy
     tables
@@ -32,11 +46,11 @@ buildPythonPackage rec {
   # The tests are broken: `ModuleNotFoundError: No module named 'deepdish.six.conf'`
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Flexible HDF5 saving/loading and other data science tools from the University of Chicago";
     mainProgram = "ddls";
     homepage = "https://github.com/uchicago-cs/deepdish";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ndl ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ndl ];
   };
 }
