From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.django-rest-registration: fix build
Date: Sun, 06 Apr 2025 16:07:37 +0000
Message-ID: <396590.patch.ce41ef26fa6b@nixpkgs.nixlore.dev>
In-Reply-To: <396590@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590/commits/ce41ef26fa6b4dfb7590dc7cb41cbd80ab2a0be2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong jwt dependency broke a test. Accelerate the otherwise slow tests
with xdist and clean up and reannotate failing tests.
---
 .../django-rest-registration/default.nix               | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-rest-registration/default.nix b/pkgs/development/python-modules/django-rest-registration/default.nix
index 695da5c5470c..bd3f7ff6e52c 100644
--- a/pkgs/development/python-modules/django-rest-registration/default.nix
+++ b/pkgs/development/python-modules/django-rest-registration/default.nix
@@ -5,9 +5,10 @@
   djangorestframework,
   fetchFromGitHub,
   pytest-django,
+  pytest-xdist,
   pytestCheckHook,
   pythonOlder,
-  jwt,
+  pyjwt,
   setuptools,
 }:
 
@@ -35,16 +36,15 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-django
-    jwt
+    pytest-xdist
+    pyjwt
   ];
 
   pythonImportsCheck = [ "rest_registration" ];
 
   disabledTests = [
-    # This test fails on Python 3.10
+    # Failed: DID NOT RAISE <class 'rest_registration.utils.html.MLStripperParseFailed'>
     "test_convert_html_to_text_fails"
-    # This test is broken and was removed after 0.7.3. Remove this line once version > 0.7.3
-    "test_coreapi_autoschema_success"
   ];
 
   meta = {
