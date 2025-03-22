From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pecan: refactor
Date: Sat, 22 Mar 2025 02:35:34 +0000
Message-ID: <392001.patch.0fb1bac9acba@nixpkgs.nixlore.dev>
In-Reply-To: <392001@nixpkgs.nixlore.dev>
References: <392001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392001/commits/0fb1bac9acbaa52dcec6450815926bc615d8dfc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pecan/default.nix          | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pecan/default.nix b/pkgs/development/python-modules/pecan/default.nix
index 4aabfecdbb23..243cd6c6da3a 100644
--- a/pkgs/development/python-modules/pecan/default.nix
+++ b/pkgs/development/python-modules/pecan/default.nix
@@ -1,45 +1,45 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
-  logutils,
-  mako,
-  webob,
-  webtest,
-  pythonOlder,
-  pytestCheckHook,
+  fetchPypi,
   genshi,
   gunicorn,
   jinja2,
+  mako,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
   sqlalchemy,
   virtualenv,
-  setuptools,
+  webob,
+  webtest,
 }:
 
 buildPythonPackage rec {
   pname = "pecan";
   version = "1.6.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-X9RGlYPu0t7Te00QpHDhGl3j88lj3IeYTncuJcVv7T4=";
   };
 
-  propagatedBuildInputs = [
-    logutils
+  build-system = [ setuptools ];
+
+  dependencies = [
     mako
-    webob
     setuptools
+    webob
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     genshi
     gunicorn
     jinja2
+    pytestCheckHook
     sqlalchemy
     virtualenv
     webtest
@@ -50,9 +50,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pecan" ];
 
   meta = with lib; {
-    changelog = "https://pecan.readthedocs.io/en/latest/changes.html";
     description = "WSGI object-dispatching web framework";
     homepage = "https://www.pecanpy.org/";
+    changelog = "https://github.com/pecan/pecan/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ applePrincess ];
   };
