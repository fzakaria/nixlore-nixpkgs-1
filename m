From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.testtools: refactor
Date: Sat, 18 Nov 2023 12:39:56 +0000
Message-ID: <268301.patch.3388d8db3618@nixpkgs.nixlore.dev>
In-Reply-To: <268301@nixpkgs.nixlore.dev>
References: <268301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268301/commits/3388d8db361840d054fb5c7d53b3da43da8ae059
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/testtools/default.nix      | 47 ++++++++++++++-----
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
index 33bbdd9ae236..2c4fc1a22de4 100644
--- a/pkgs/development/python-modules/testtools/default.nix
+++ b/pkgs/development/python-modules/testtools/default.nix
@@ -1,36 +1,57 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, hatch-vcs
+, hatchling
+, pythonOlder
 , pythonRelaxDepsHook
-, pbr
-, python-mimeparse
-, extras
-, traceback2
+, setuptools
 , testscenarios
+, traceback2
 }:
 
 buildPythonPackage rec {
   pname = "testtools";
   version = "2.7.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-323pYBDinuIfY3oUfqvzDVCyXjhB3R1o+T7onOd+Nmw=";
+    hash = "sha256-323pYBDinuIfY3oUfqvzDVCyXjhB3R1o+T7onOd+Nmw=";
   };
 
-  propagatedBuildInputs = [ pbr python-mimeparse extras ];
-  buildInputs = [ traceback2 ];
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
+  pythonRemoveDeps = [
+    "fixtures"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+    hatchling
+    hatch-vcs
+  ];
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  buildInputs = [
+    traceback2
+  ];
 
   # testscenarios has a circular dependency on testtools
   doCheck = false;
-  nativeCheckInputs = [ testscenarios ];
 
-  pythonRemoveDeps = [ "fixtures" ];
+  pythonImportsCheck = [
+    "testtools"
+  ];
 
-  meta = {
+  meta = with lib; {
     description = "A set of extensions to the Python standard library's unit testing framework";
-    homepage = "https://pypi.python.org/pypi/testtools";
-    license = lib.licenses.mit;
+    homepage = "https://github.com/testing-cabal/testtools";
+    changelog = "https://github.com/testing-cabal/testtools/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
 }
