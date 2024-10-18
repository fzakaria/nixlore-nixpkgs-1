From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.numpy-stl: refactor
Date: Fri, 18 Oct 2024 19:07:14 +0000
Message-ID: <349599.patch.948be822d284@nixpkgs.nixlore.dev>
In-Reply-To: <349599@nixpkgs.nixlore.dev>
References: <349599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349599/commits/948be822d284e76d955f5293f460d355ea282bb3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-stl/default.nix       | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-stl/default.nix b/pkgs/development/python-modules/numpy-stl/default.nix
index fd1911a81875..ef46c1724e03 100644
--- a/pkgs/development/python-modules/numpy-stl/default.nix
+++ b/pkgs/development/python-modules/numpy-stl/default.nix
@@ -2,28 +2,31 @@
   lib,
   buildPythonPackage,
   cython,
-  enum34,
   fetchPypi,
-  nine,
   numpy,
   pytestCheckHook,
   python-utils,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "numpy-stl";
   version = "3.1.1";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-947qYsgJOL9T6pFPpbbJL0SPDqtWCeDlpzfd4DlAQzQ=";
   };
 
-  propagatedBuildInputs = [
-    cython
-    enum34
-    nine
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ cython ];
+
+  dependencies = [
     numpy
     python-utils
   ];
@@ -35,6 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library to make reading, writing and modifying both binary and ascii STL files easy";
     homepage = "https://github.com/WoLpH/numpy-stl/";
+    changelog = "https://github.com/wolph/numpy-stl/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = [ ];
   };
