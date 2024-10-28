From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tables: 3.9.2 -> 3.10.1
Date: Mon, 28 Oct 2024 07:37:41 +0000
Message-ID: <351829.patch.e28f772be0bb@nixpkgs.nixlore.dev>
In-Reply-To: <351829@nixpkgs.nixlore.dev>
References: <351829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351829/commits/e28f772be0bb7026da3d84ba92e533cf21a67165
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tables/default.nix         | 32 +++++++++++--------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
index e7f22b68f39f..791e7e5cecff 100644
--- a/pkgs/development/python-modules/tables/default.nix
+++ b/pkgs/development/python-modules/tables/default.nix
@@ -3,6 +3,7 @@
   fetchPypi,
   buildPythonPackage,
   pythonOlder,
+  pkg-config,
   blosc2,
   bzip2,
   c-blosc,
@@ -14,6 +15,7 @@
   packaging,
   setuptools,
   sphinx,
+  typing-extensions,
   # Test inputs
   python,
   pytest,
@@ -22,21 +24,30 @@
 
 buildPythonPackage rec {
   pname = "tables";
-  version = "3.9.2";
+  version = "3.10.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-1HAmPC5QxLfIY1oNmawf8vnnBMJNceX6M8RSnn0K2cM=";
+    hash = "sha256-SqB6xzS5wDe66vRK7GTskCrSR/V4EbWfMMTjHTHxJs8=";
   };
 
   nativeBuildInputs = [
+    sphinx
+    py-cpuinfo
+    pkg-config
+  ];
+
+  dependencies = [
     blosc2
     cython
+    packaging
     setuptools
-    sphinx
+    numpy
+    numexpr
+    typing-extensions
   ];
 
   buildInputs = [
@@ -47,14 +58,6 @@ buildPythonPackage rec {
     lzo
   ];
 
-  propagatedBuildInputs = [
-    blosc2
-    py-cpuinfo
-    numpy
-    numexpr
-    packaging # uses packaging.version at runtime
-  ];
-
   # When doing `make distclean`, ignore docs
   postPatch = ''
     substituteInPlace Makefile --replace "src doc" "src"
@@ -84,6 +87,7 @@ buildPythonPackage rec {
 
   preCheck = ''
     cd ..
+    export HOME=$(mktemp -d)
   '';
 
   # Runs the light (yet comprehensive) subset of the test suite.
@@ -96,11 +100,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "tables" ];
 
-  meta = with lib; {
+  meta = {
     description = "Hierarchical datasets for Python";
     homepage = "https://www.pytables.org/";
     changelog = "https://github.com/PyTables/PyTables/releases/tag/v${version}";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ drewrisinger ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drewrisinger ];
   };
 }
