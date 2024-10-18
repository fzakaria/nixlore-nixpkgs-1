From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.brotlipy: refactor
Date: Fri, 18 Oct 2024 19:19:31 +0000
Message-ID: <349609.patch.fe9041ab9c51@nixpkgs.nixlore.dev>
In-Reply-To: <349609@nixpkgs.nixlore.dev>
References: <349609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349609/commits/fe9041ab9c51da5ff82ffe6766680a329b498d97
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/brotlipy/default.nix       | 32 +++++++++++--------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/brotlipy/default.nix b/pkgs/development/python-modules/brotlipy/default.nix
index c72021871784..0c8a0ba0e166 100644
--- a/pkgs/development/python-modules/brotlipy/default.nix
+++ b/pkgs/development/python-modules/brotlipy/default.nix
@@ -1,47 +1,51 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   cffi,
-  enum34,
   construct,
-  pytest,
+  fetchPypi,
   hypothesis,
+  pytest,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "brotlipy";
   version = "0.7.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "36def0b859beaf21910157b4c33eb3b06d8ce459c942102f16988cca6ea164df";
+    hash = "sha256-Nt7wuFm+ryGRAVe0wz6zsG2M5FnJQhAvFpiMym6hZN8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  propagatedNativeBuildInputs = [ cffi ];
+
+  dependencies = [
     cffi
-    enum34
     construct
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
-
   nativeCheckInputs = [
-    pytest
     hypothesis
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    py.test
-  '';
-
   # Missing test files
   doCheck = false;
 
+  pythonImportsCheck = [ "brotli" ];
+
   meta = {
     description = "Python bindings for the reference Brotli encoder/decoder";
     homepage = "https://github.com/python-hyper/brotlipy/";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
