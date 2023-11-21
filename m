From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.junit2html: refactor
Date: Tue, 21 Nov 2023 20:40:31 +0000
Message-ID: <269039.patch.490ab8ba4df7@nixpkgs.nixlore.dev>
In-Reply-To: <269039@nixpkgs.nixlore.dev>
References: <269039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269039/commits/490ab8ba4df7b0d38e1cca417711e74e4c51d06e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/junit2html/default.nix     | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/junit2html/default.nix b/pkgs/development/python-modules/junit2html/default.nix
index 744456950354..bc21fdb74bf7 100644
--- a/pkgs/development/python-modules/junit2html/default.nix
+++ b/pkgs/development/python-modules/junit2html/default.nix
@@ -1,12 +1,10 @@
 { lib
-, fetchPypi
 , buildPythonPackage
-, nix-update-script
-
-, setuptools
-, wheel
-
+, fetchPypi
 , jinja2
+, pytestCheckHook
+, pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -14,27 +12,31 @@ buildPythonPackage rec {
   version = "30.1.3";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-1q6KpKdrZvp8XvxGCkoorlZDDgvGg/imTX8+NEOBbWs=";
   };
 
-  passthru.updateScript = nix-update-script { };
-
   nativeBuildInputs = [
     setuptools
-    wheel
   ];
 
   propagatedBuildInputs = [
     jinja2
   ];
 
-  pythonImportsCheck = [ "junit2htmlreport" ];
+  # Tests are not shipped with PyPi and source is not tagged
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "junit2htmlreport"
+  ];
 
   meta = with lib; {
     description = "Generate HTML reports from Junit results";
-    homepage = "https://pypi.org/project/junit2html/";
+    homepage = "https://gitlab.com/inorton/junit2html";
     license = licenses.mit;
     maintainers = with maintainers; [ otavio ];
     mainProgram = "junit2html";
