From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-rest-registration: fix build
Date: Sun, 08 Dec 2024 06:19:59 +0000
Message-ID: <363076.patch.99abf472d32a@nixpkgs.nixlore.dev>
In-Reply-To: <363076@nixpkgs.nixlore.dev>
References: <363076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363076/commits/99abf472d32a06ca6fe950613732f0082eb9efb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0419cb537e6e60c40463a8664a8becec3bd7444d)
---
 .../django-rest-registration/default.nix        | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-rest-registration/default.nix b/pkgs/development/python-modules/django-rest-registration/default.nix
index b62c60d70372..2644da1d606f 100644
--- a/pkgs/development/python-modules/django-rest-registration/default.nix
+++ b/pkgs/development/python-modules/django-rest-registration/default.nix
@@ -7,23 +7,27 @@
   pytest-django,
   pytestCheckHook,
   pythonOlder,
+  jwt,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-rest-registration";
   version = "0.9.0";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "apragacz";
-    repo = pname;
+    repo = "django-rest-registration";
     rev = "refs/tags/v${version}";
     hash = "sha256-EaS1qN7GpfPPeSLwwQdVWSRO2dv0DG5LD7vnXckz4Bg=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     django
     djangorestframework
   ];
@@ -31,6 +35,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-django
+    jwt
   ];
 
   pythonImportsCheck = [ "rest_registration" ];
@@ -42,11 +47,11 @@ buildPythonPackage rec {
     "test_coreapi_autoschema_success"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "User-related REST API based on the awesome Django REST Framework";
     homepage = "https://github.com/apragacz/django-rest-registration/";
     changelog = "https://github.com/apragacz/django-rest-registration/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sephi ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sephi ];
   };
 }
