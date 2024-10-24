From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flask-wtf: 1.2.1 -> 1.2.2
Date: Thu, 24 Oct 2024 18:22:33 +0000
Message-ID: <350988.patch.9d231970ab29@nixpkgs.nixlore.dev>
In-Reply-To: <350988@nixpkgs.nixlore.dev>
References: <350988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350988/commits/9d231970ab2919fc26f75e55cb578bdb42ecdcf6
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pallets-eco/flask-wtf/compare/v1.2.1...v1.2.2
---
 .../python-modules/flask-wtf/default.nix      | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
index 09fa23575fa4..adafdec67b2b 100644
--- a/pkgs/development/python-modules/flask-wtf/default.nix
+++ b/pkgs/development/python-modules/flask-wtf/default.nix
@@ -14,23 +14,23 @@
 
 buildPythonPackage rec {
   pname = "flask-wtf";
-  version = "1.2.1";
-  format = "pyproject";
+  version = "1.2.2";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     pname = "flask_wtf";
     inherit version;
-    hash = "sha256-i7Jp65u0a4fnyCM9fn3r3x+LdL+QzBeJmIwps3qXtpU=";
+    hash = "sha256-edLuHkNs9XC8y32RZTP6GHV6LxjCkKzP+rG5oLaEZms=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     flask
     itsdangerous
     wtforms
@@ -42,10 +42,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::DeprecationWarning"
-  ];
+  pythonImportsCheck = [ "flask_wtf" ];
 
   meta = with lib; {
     description = "Simple integration of Flask and WTForms";
@@ -54,7 +51,7 @@ buildPythonPackage rec {
       mic92
       anthonyroussel
     ];
-    homepage = "https://github.com/lepture/flask-wtf/";
-    changelog = "https://github.com/wtforms/flask-wtf/releases/tag/v${version}";
+    homepage = "https://github.com/pallets-eco/flask-wtf/";
+    changelog = "https://github.com/pallets-eco/flask-wtf/releases/tag/v${version}";
   };
 }
