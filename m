From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-tables2: 2.7.0 -> 2.7.1
Date: Mon, 23 Dec 2024 00:42:50 +0000
Message-ID: <367505.patch.93cba7acf847@nixpkgs.nixlore.dev>
In-Reply-To: <367505@nixpkgs.nixlore.dev>
References: <367505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367505/commits/93cba7acf847598b135183063ae07e7f672f4639
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jieter/django-tables2/blob/v2.7.1/CHANGELOG.md
---
 .../python-modules/django-tables2/default.nix | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/django-tables2/default.nix b/pkgs/development/python-modules/django-tables2/default.nix
index b5692c1d0f6d..ba0d88373064 100644
--- a/pkgs/development/python-modules/django-tables2/default.nix
+++ b/pkgs/development/python-modules/django-tables2/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -12,6 +11,7 @@
   tablib,
 
   # tests
+  django-filter,
   lxml,
   openpyxl,
   psycopg2,
@@ -23,21 +23,19 @@
 
 buildPythonPackage rec {
   pname = "django-tables2";
-  version = "2.7.0";
+  version = "2.7.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jieter";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-VB7xmcBncTUYllzKS4o7G7u+KoivMiiEQGZ4x+Rnces=";
+    repo = "django-tables2";
+    tag = "v${version}";
+    hash = "sha256-DhPQM/OEd8ViEm7cLbb/KCb6bjyoqKnbGOcqkTPRRxo=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
   optional-dependencies = {
     tablib = [ tablib ] ++ tablib.optional-dependencies.xls ++ tablib.optional-dependencies.yaml;
@@ -46,6 +44,7 @@ buildPythonPackage rec {
   env.DJANGO_SETTINGS_MODULE = "tests.app.settings";
 
   nativeCheckInputs = [
+    django-filter
     lxml
     openpyxl
     psycopg2
@@ -55,11 +54,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  disabledTestPaths = [
-    # requires django-filters
-    "tests/test_views.py"
-  ];
-
   meta = with lib; {
     changelog = "https://github.com/jieter/django-tables2/blob/v${version}/CHANGELOG.md";
     description = "Django app for creating HTML tables";
