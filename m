From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-oauth-toolkit: use pytest-cov-stub
Date: Fri, 08 Nov 2024 03:34:01 +0000
Message-ID: <354386.patch.f36ddf89a808@nixpkgs.nixlore.dev>
In-Reply-To: <354386@nixpkgs.nixlore.dev>
References: <354386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354386/commits/f36ddf89a808d27c6c38e1423ebc9eb19dcd60a4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and only expose DJANGO_SETTINGS_MODULE for tests.
---
 .../python-modules/django-oauth-toolkit/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-oauth-toolkit/default.nix b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
index 41265d7e99c7..30007c812b3c 100644
--- a/pkgs/development/python-modules/django-oauth-toolkit/default.nix
+++ b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
@@ -12,6 +12,7 @@
 
   # tests
   djangorestframework,
+  pytest-cov-stub,
   pytest-django,
   pytest-mock,
   pytestCheckHook,
@@ -29,10 +30,6 @@ buildPythonPackage rec {
     hash = "sha256-Ya0KlX+vtLXN2Fgk0Gv7KemJCUTwkaH+4GQA1ByUlBY=";
   };
 
-  postPatch = ''
-    sed -i '/cov/d' pyproject.toml
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -42,12 +39,15 @@ buildPythonPackage rec {
     requests
   ];
 
-  DJANGO_SETTINGS_MODULE = "tests.settings";
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+  '';
 
   # xdist is disabled right now because it can cause race conditions on high core machines
   # https://github.com/jazzband/django-oauth-toolkit/issues/1300
   nativeCheckInputs = [
     djangorestframework
+    pytest-cov-stub
     pytest-django
     # pytest-xdist
     pytest-mock
