From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.django-allauth: 65.3.1 -> 65.4.1
Date: Sat, 01 Mar 2025 09:10:14 +0000
Message-ID: <386013.patch.99da0485450b@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/99da0485450b13a2cd9e7ff2e61f8d70a89384f1
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-allauth/default.nix | 28 ++++++++++---------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 879b61069e5b..44d67e5c22e5 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -25,10 +25,14 @@
   qrcode,
 
   # tests
+  django-ninja,
+  djangorestframework,
   pillow,
-  pytestCheckHook,
+  psycopg2,
   pytest-asyncio,
   pytest-django,
+  pytestCheckHook,
+  pyyaml,
 
   # passthru tests
   dj-rest-auth,
@@ -36,7 +40,7 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "65.3.1";
+  version = "65.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -45,16 +49,12 @@ buildPythonPackage rec {
     owner = "pennersr";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-IgadrtOQt3oY2U/+JWBs5v97aaWz5oinz5QUdGXBqO4=";
+    hash = "sha256-z5vaNopIk1CAV+TpH/V3Y6lXf7ztU4QeHZ9OTSPCgc0=";
   };
 
-  nativeBuildInputs = [
-    gettext
-  ];
+  nativeBuildInputs = [ gettext ];
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     asgiref
@@ -83,10 +83,14 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "allauth" ];
 
   nativeCheckInputs = [
+    django-ninja
+    djangorestframework
     pillow
-    pytestCheckHook
+    psycopg2
     pytest-asyncio
     pytest-django
+    pytestCheckHook
+    pyyaml
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTests = [
@@ -94,9 +98,7 @@ buildPythonPackage rec {
     "test_login"
   ];
 
-  passthru.tests = {
-    inherit dj-rest-auth;
-  };
+  passthru.tests = { inherit dj-rest-auth; };
 
   meta = with lib; {
     changelog = "https://github.com/pennersr/django-allauth/blob/${version}/ChangeLog.rst";
