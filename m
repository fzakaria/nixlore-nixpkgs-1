From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-haystack: refactor
Date: Sun, 27 Oct 2024 08:08:37 +0000
Message-ID: <351592.patch.d2e3c844c45a@nixpkgs.nixlore.dev>
In-Reply-To: <351592@nixpkgs.nixlore.dev>
References: <351592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351592/commits/d2e3c844c45a29d058a8e4e4a07c8aff09a6450c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- remove superfluous coments
- update disabled
---
 .../django-haystack/default.nix               | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/django-haystack/default.nix b/pkgs/development/python-modules/django-haystack/default.nix
index f74215dd1e8d..1f551f8f1d5a 100644
--- a/pkgs/development/python-modules/django-haystack/default.nix
+++ b/pkgs/development/python-modules/django-haystack/default.nix
@@ -1,32 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
-  fetchPypi,
-
-  # build dependencies
-  setuptools,
-  setuptools-scm,
-
-  # dependencies
   django,
-  packaging,
-
-  # tests
   elasticsearch,
+  fetchPypi,
   geopy,
+  packaging,
   pysolr,
   python-dateutil,
+  pythonOlder,
   requests,
+  setuptools-scm,
+  setuptools,
   whoosh,
 }:
 
 buildPythonPackage rec {
   pname = "django-haystack";
   version = "3.3.0";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "django_haystack";
@@ -40,7 +34,8 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [ django ];
-  propagatedBuildInputs = [ packaging ];
+
+  dependencies = [ packaging ];
 
   optional-dependencies = {
     elasticsearch = [ elasticsearch ];
@@ -54,7 +49,6 @@ buildPythonPackage rec {
     whoosh
   ] ++ optional-dependencies.elasticsearch;
 
-
   checkPhase = ''
     runHook preCheck
     python test_haystack/run_tests.py
@@ -64,6 +58,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Pluggable search for Django";
     homepage = "http://haystacksearch.org/";
+    changelog = "https://github.com/django-haystack/django-haystack/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = [ ];
   };
