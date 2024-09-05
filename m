From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.xarray: 2024.6.0 -> 2024.07.0
Date: Thu, 05 Sep 2024 22:34:18 +0000
Message-ID: <339923.patch.0aa5a0259086@nixpkgs.nixlore.dev>
In-Reply-To: <339923@nixpkgs.nixlore.dev>
References: <339923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339923/commits/0aa5a025908680f2e25071afef74d6bf03dcc3ab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pydata/xarray/blob/v2024.07.0/doc/whats-new.rst
---
 .../python-modules/xarray/default.nix         | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 9ea50cdae157..a0abc6074a35 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  flaky,
+  fetchFromGitHub,
   numpy,
   packaging,
   pandas,
@@ -14,40 +13,37 @@
 
 buildPythonPackage rec {
   pname = "xarray";
-  version = "2024.6.0";
+  version = "2024.07.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-C5HgvE3AKWlHlHZA/jHsboZ84ljS98vBC+30ptaDQMc=";
+  src = fetchFromGitHub {
+    owner = "pydata";
+    repo = "xarray";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pt0qnkgf3E/QQHQAaZLommakhqEJ4NuTyjx5tdk2N1U=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     packaging
     pandas
   ];
 
   nativeCheckInputs = [
-    flaky
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
-    # ModuleNotFoundError: No module named 'xarray.datatree_'
-    "--ignore xarray/tests/datatree"
-  ];
-
   pythonImportsCheck = [ "xarray" ];
 
   meta = with lib; {
+    changelog = "https://github.com/pydata/xarray/blob/${src.rev}/doc/whats-new.rst";
     description = "N-D labeled arrays and datasets in Python";
     homepage = "https://github.com/pydata/xarray";
     license = licenses.asl20;
