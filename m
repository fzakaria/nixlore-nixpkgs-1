From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.drf-spectacular: refactor
Date: Mon, 13 May 2024 07:36:29 +0000
Message-ID: <311282.patch.b74bbe882117@nixpkgs.nixlore.dev>
In-Reply-To: <311282@nixpkgs.nixlore.dev>
References: <311282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311282/commits/b74bbe882117ec3e5cec8adaa3a8d0403bc3f94c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drf-spectacular/default.nix               | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index f38a2fbf86bc..bc54ba30b98d 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -1,7 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
-, fetchpatch
 , dj-rest-auth
 , django
 , django-allauth
@@ -18,19 +16,25 @@
 , drf-jwt
 , drf-nested-routers
 , drf-spectacular-sidecar
+, fetchFromGitHub
+, fetchpatch
 , inflection
 , jsonschema
 , psycopg2
 , pytest-django
 , pytestCheckHook
+, pythonOlder
 , pyyaml
+, setuptools
 , uritemplate
 }:
 
 buildPythonPackage rec {
   pname = "drf-spectacular";
   version = "0.27.1";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "tfranzel";
@@ -47,7 +51,11 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     django
     djangorestframework
     inflection
@@ -77,9 +85,9 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # requires django with gdal
+    # Test requires django with gdal
     "test_rest_framework_gis"
-    # outdated test artifact
+    # Outdated test artifact
     "test_pydantic_decoration"
   ];
 
