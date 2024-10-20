From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.fabric: modernize
Date: Sun, 20 Oct 2024 17:07:21 +0000
Message-ID: <350059.patch.9d8c0d2ea44d@nixpkgs.nixlore.dev>
In-Reply-To: <350059@nixpkgs.nixlore.dev>
References: <350059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350059/commits/9d8c0d2ea44d3346bb87e69312e833151e6f1111
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fabric/default.nix         | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index 5a7530c12c7c..981fa196d0f5 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -8,14 +8,16 @@
   mock,
   paramiko,
   pynacl,
-  pytestCheckHook,
+  pypaInstallHook,
   pytest-relaxed,
+  pytestCheckHook,
+  setuptoolsBuildHook,
 }:
 
 buildPythonPackage rec {
   pname = "fabric";
   version = "3.2.2";
-  format = "setuptools";
+  pyproject = false;
 
   src = fetchPypi {
     inherit pname version;
@@ -28,18 +30,23 @@ buildPythonPackage rec {
         --replace ', "pathlib2"' ' '
   '';
 
-  propagatedBuildInputs = [
-    invoke
-    paramiko
+  nativeBuildInputs = [
+    pypaInstallHook
+    setuptoolsBuildHook
+  ];
+
+  dependencies = [
     cryptography
     decorator
+    invoke
+    paramiko
     pynacl
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-relaxed
     mock
+    pytest-relaxed
+    pytestCheckHook
   ];
 
   # ==================================== ERRORS ====================================
@@ -50,11 +57,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fabric" ];
 
-  meta = with lib; {
+  meta = {
     description = "Pythonic remote execution";
-    mainProgram = "fab";
-    homepage = "https://www.fabfile.org/";
-    license = licenses.bsd2;
+    homepage = "http://fabfile.org/";
+    changelog = "https://www.fabfile.org/changelog.html";
+    license = lib.licenses.bsd2;
     maintainers = [ ];
+    mainProgram = "fab";
   };
 }
