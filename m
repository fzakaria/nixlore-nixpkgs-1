From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python312Packages.django-cors-headers: refactor
Date: Wed, 15 Jan 2025 21:17:20 +0000
Message-ID: <374142.patch.f112d204e18a@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/f112d204e18aafce8b78852ef26f19054739bb05
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-cors-headers/default.nix            | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-cors-headers/default.nix b/pkgs/development/python-modules/django-cors-headers/default.nix
index ab6026814d42..c175f21bc01b 100644
--- a/pkgs/development/python-modules/django-cors-headers/default.nix
+++ b/pkgs/development/python-modules/django-cors-headers/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
-  fetchFromGitHub,
+  asgiref,
   buildPythonPackage,
-  setuptools,
   django,
+  fetchFromGitHub,
   pytest-django,
   pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -13,16 +15,21 @@ buildPythonPackage rec {
   version = "4.6.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.9";
+
   src = fetchFromGitHub {
     owner = "adamchainz";
-    repo = pname;
-    rev = version;
+    repo = "django-cors-headers";
+    tag = version;
     hash = "sha256-Dvsuj+U1YFC9jT5qkh2h1aL71JkRsAyXW4rxhLzEbOw=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ django ];
+  dependencies = [
+    asgiref
+    django
+  ];
 
   nativeCheckInputs = [
     pytest-django
@@ -34,6 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Django app for handling server Cross-Origin Resource Sharing (CORS) headers";
     homepage = "https://github.com/OttoYiu/django-cors-headers";
+    changelog = "https://github.com/adamchainz/django-cors-headers/blob/${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = [ ];
   };
