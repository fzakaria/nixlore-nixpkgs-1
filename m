From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.scikit-rf: refactor
Date: Fri, 02 Aug 2024 01:01:23 +0000
Message-ID: <331647.patch.c596b526d6ea@nixpkgs.nixlore.dev>
In-Reply-To: <331647@nixpkgs.nixlore.dev>
References: <331647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331647/commits/c596b526d6eacafeea46da7e46108dea0c507f72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-rf/default.nix      | 34 +++++++------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
index a59817d42491..39a5e8437ab1 100644
--- a/pkgs/development/python-modules/scikit-rf/default.nix
+++ b/pkgs/development/python-modules/scikit-rf/default.nix
@@ -8,9 +8,6 @@
   scipy,
   pandas,
   matplotlib,
-  tox,
-  coverage,
-  flake8,
   nbval,
   pyvisa,
   networkx,
@@ -22,12 +19,8 @@
   sphinx,
   nbsphinx,
   openpyxl,
-  qtpy,
-  pyqtgraph,
-  pyqt5,
   setuptools,
   pytestCheckHook,
-  pytest-cov,
   pytest-mock,
 }:
 
@@ -40,20 +33,25 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "scikit-rf";
-    repo = pname;
+    repo = "scikit-rf";
     rev = "refs/tags/v${version}";
     hash = "sha256-K+iOpgEKwYtv8be/dLeDHYUDI8xZsoqB7mYDkVeCA10=";
   };
 
-  buildInputs = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "--cov=skrf" ""
+  '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numpy
     scipy
     pandas
   ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     plot = [ matplotlib ];
     xlsx = [ openpyxl ];
     netw = [ networkx ];
@@ -68,28 +66,20 @@ buildPythonPackage rec {
       nbsphinx
       openpyxl
     ];
-    qtapps = [
-      qtpy
-      pyqtgraph
-      pyqt5
-    ];
   };
 
+  env = lib.optionalAttrs stdenv.isDarwin { MPLBACKEND = "Agg"; };
+
   nativeCheckInputs = [
-    tox
-    coverage
-    flake8
-    pytest-cov
     pytest-mock
     nbval
     matplotlib
     pyvisa
     openpyxl
     networkx
+    pytestCheckHook
   ];
 
-  checkInputs = [ pytestCheckHook ];
-
   # test_calibration.py generates a divide by zero error on darwin
   # https://github.com/scikit-rf/scikit-rf/issues/972
   disabledTestPaths = lib.optional (
