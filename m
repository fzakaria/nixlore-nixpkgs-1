From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] python312Packages.pyemd: refactor
Date: Sun, 05 Jan 2025 12:39:18 +0000
Message-ID: <371116.patch.1eaa2ce74763@nixpkgs.nixlore.dev>
In-Reply-To: <371116@nixpkgs.nixlore.dev>
References: <371116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371116/commits/1eaa2ce74763b265bcf3d20287c6809f4b5550ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyemd/default.nix          | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyemd/default.nix b/pkgs/development/python-modules/pyemd/default.nix
index 16d5cde88691..583f51d1d37b 100644
--- a/pkgs/development/python-modules/pyemd/default.nix
+++ b/pkgs/development/python-modules/pyemd/default.nix
@@ -1,48 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
-  fetchPypi,
   cython,
+  fetchPypi,
+  numpy,
   oldest-supported-numpy,
   packaging,
-  setuptools,
-  setuptools-scm,
-  wheel,
-  numpy,
   pytestCheckHook,
+  pythonOlder,
+  setuptools-scm,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyemd";
   version = "1.0.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  format = "pyproject";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-tCta57LRWx1N7mOBDqeYo5IX6Kdre0nA62OoTg/ZAP4=";
   };
 
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
   nativeBuildInputs = [
     cython
     numpy
     oldest-supported-numpy
     packaging
-    setuptools
-    setuptools-scm
-    wheel
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Python wrapper for Ofir Pele and Michael Werman's implementation of the Earth Mover's Distance";
     homepage = "https://github.com/wmayner/pyemd";
+    changelog = "https://github.com/wmayner/pyemd/releases/tag/${version}";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
