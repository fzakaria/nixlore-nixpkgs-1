From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.requests-gssapi: refactor
Date: Sun, 11 Feb 2024 16:03:42 +0000
Message-ID: <288070.patch.736a64e7eecd@nixpkgs.nixlore.dev>
In-Reply-To: <288070@nixpkgs.nixlore.dev>
References: <288070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288070/commits/736a64e7eecd1ba243348279ee6c1521238a5b54
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-gssapi/default.nix               | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/requests-gssapi/default.nix b/pkgs/development/python-modules/requests-gssapi/default.nix
index f189acf45ffd..2cb07568fd98 100644
--- a/pkgs/development/python-modules/requests-gssapi/default.nix
+++ b/pkgs/development/python-modules/requests-gssapi/default.nix
@@ -1,26 +1,30 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
 , gssapi
-, lib
 , pytestCheckHook
 , pythonOlder
 , requests
 , setuptools
 }:
+
 buildPythonPackage rec {
   pname = "requests-gssapi";
   version = "1.2.3";
+  pyproject = true;
+
   disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-IHhFCJgUAfcVPJM+7QlTOJM6QIGNplolnb8tgNzLFQ4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     gssapi
     requests
   ];
@@ -29,13 +33,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportCheck = [ "requests_gssapi" ];
+  pythonImportCheck = [
+    "requests_gssapi"
+  ];
 
   meta = with lib; {
     description = "A GSSAPI authentication handler for python-requests";
     homepage = "https://github.com/pythongssapi/requests-gssapi";
-    changelog = "https://github.com/pythongssapi/requests-gssapi/blob/v${version}/HISTORY.rst";
+    changelog = "https://github.com/pythongssapi/requests-gssapi/blob/v${version}/HISTORY.rst"
+    license = licenses.isc;
     maintainers = with maintainers; [ javimerino ];
-    license = [ licenses.isc ];
   };
 }
