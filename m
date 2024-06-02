From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.btrees: refactor
Date: Sun, 02 Jun 2024 02:35:36 +0000
Message-ID: <316572.patch.3a9b6190eb79@nixpkgs.nixlore.dev>
In-Reply-To: <316572@nixpkgs.nixlore.dev>
References: <316572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316572/commits/3a9b6190eb79cab4fb356850795979248c9f1190
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/btrees/default.nix         | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/btrees/default.nix b/pkgs/development/python-modules/btrees/default.nix
index 52aafcf554b6..ba4a40ee51e7 100644
--- a/pkgs/development/python-modules/btrees/default.nix
+++ b/pkgs/development/python-modules/btrees/default.nix
@@ -3,19 +3,19 @@
   fetchPypi,
   buildPythonPackage,
   persistent,
+  setuptools,
   zope-interface,
   transaction,
-  zope-testrunner,
-  python,
+  pytestCheckHook,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "btrees";
   version = "6.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "BTrees";
@@ -23,20 +23,27 @@ buildPythonPackage rec {
     hash = "sha256-9puM3TNDThPhgCFruCrgt80x+t+3zFWWlcs3MZyjX/A=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    persistent
+    setuptools
+  ];
+
+  dependencies = [
     persistent
     zope-interface
   ];
 
   nativeCheckInputs = [
     transaction
-    zope-testrunner
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    ${python.interpreter} -m zope.testrunner --test-path=src --auto-color --auto-progress
-    runHook postCheck
+  preCheck = ''
+    pushd $out
+  '';
+
+  postCheck = ''
+    popd
   '';
 
   pythonImportsCheck = [
