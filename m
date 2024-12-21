From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace pythonImportCheck(s) with pythonImportsCheck
Date: Sat, 21 Dec 2024 15:02:47 +0000
Message-ID: <367120.patch.0f4860c3cc22@nixpkgs.nixlore.dev>
In-Reply-To: <367120@nixpkgs.nixlore.dev>
References: <367120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367120/commits/0f4860c3cc227888ffc115756b44bda7dbd78cff
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-cms/default.nix          | 2 +-
 .../development/python-modules/django-filingcabinet/default.nix | 2 +-
 pkgs/development/python-modules/django-json-widget/default.nix  | 2 +-
 .../python-modules/djangocms-admin-style/default.nix            | 2 +-
 pkgs/development/python-modules/djangocms-alias/default.nix     | 2 +-
 .../python-modules/djangocms-text-ckeditor/default.nix          | 2 +-
 pkgs/development/python-modules/meep/default.nix                | 2 +-
 pkgs/development/python-modules/picologging/default.nix         | 2 +-
 pkgs/development/python-modules/pycangjie/default.nix           | 2 +-
 pkgs/development/python-modules/python-poppler/default.nix      | 2 +-
 pkgs/development/python-modules/qtile-bonsai/default.nix        | 2 +-
 11 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/django-cms/default.nix b/pkgs/development/python-modules/django-cms/default.nix
index 06ddb23e699f..12082d2d5079 100644
--- a/pkgs/development/python-modules/django-cms/default.nix
+++ b/pkgs/development/python-modules/django-cms/default.nix
@@ -89,7 +89,7 @@ buildPythonPackage rec {
     });
   };
 
-  pythonImportCheck = [ "cms" ];
+  pythonImportsCheck = [ "cms" ];
 
   meta = {
     description = "Lean enterprise content management powered by Django";
diff --git a/pkgs/development/python-modules/django-filingcabinet/default.nix b/pkgs/development/python-modules/django-filingcabinet/default.nix
index 85ea4c200a18..bbace0ec1af9 100644
--- a/pkgs/development/python-modules/django-filingcabinet/default.nix
+++ b/pkgs/development/python-modules/django-filingcabinet/default.nix
@@ -120,7 +120,7 @@ buildPythonPackage rec {
     export PLAYWRIGHT_BROWSERS_PATH="${playwright-driver.browsers}"
   '';
 
-  pythonImportCheck = [ "filingcabinet" ];
+  pythonImportsCheck = [ "filingcabinet" ];
 
   meta = {
     description = "Django app that manages documents with pages, annotations and collections";
diff --git a/pkgs/development/python-modules/django-json-widget/default.nix b/pkgs/development/python-modules/django-json-widget/default.nix
index c42f778d61a6..8f0df1ac7219 100644
--- a/pkgs/development/python-modules/django-json-widget/default.nix
+++ b/pkgs/development/python-modules/django-json-widget/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     export DJANGO_SETTINGS_MODULE=tests.settings
   '';
 
-  pythonImportCheck = [ "django_json_widget" ];
+  pythonImportsCheck = [ "django_json_widget" ];
 
   meta = {
     description = "Alternative widget that makes it easy to edit the jsonfield field of django";
diff --git a/pkgs/development/python-modules/djangocms-admin-style/default.nix b/pkgs/development/python-modules/djangocms-admin-style/default.nix
index 98791482ec83..0d2233c148db 100644
--- a/pkgs/development/python-modules/djangocms-admin-style/default.nix
+++ b/pkgs/development/python-modules/djangocms-admin-style/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage rec {
     });
   };
 
-  pythonImportCheck = [ "djangocms_admin_style" ];
+  pythonImportsCheck = [ "djangocms_admin_style" ];
 
   meta = {
     description = "Django Theme tailored to the needs of django CMS";
diff --git a/pkgs/development/python-modules/djangocms-alias/default.nix b/pkgs/development/python-modules/djangocms-alias/default.nix
index cc5520594597..1de43fc28cc0 100644
--- a/pkgs/development/python-modules/djangocms-alias/default.nix
+++ b/pkgs/development/python-modules/djangocms-alias/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
   # Disable tests because dependency djangocms-versioning isn't packaged yet.
   doCheck = false;
 
-  pythonImportCheck = [ "djangocms_alias" ];
+  pythonImportsCheck = [ "djangocms_alias" ];
 
   meta = {
     description = "Lean enterprise content management powered by Django";
diff --git a/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix b/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
index 006ff490534c..36ff0f0dc3fb 100644
--- a/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
+++ b/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   # Tests require module "djangocms-helper" which is not yet packaged
   doCheck = false;
 
-  pythonImportCheck = [ "djangocms_text_ckeditor" ];
+  pythonImportsCheck = [ "djangocms_text_ckeditor" ];
 
   meta = {
     description = "Text Plugin for django CMS using CKEditor 4";
diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index 6bd726428989..167a151245a3 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -126,7 +126,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mpiCheckPhaseHook
   ];
-  pythonImportCheck = [
+  pythonImportsCheck = [
     "meep.mpb"
   ];
   checkPhase = ''
diff --git a/pkgs/development/python-modules/picologging/default.nix b/pkgs/development/python-modules/picologging/default.nix
index 80a96cb6161f..9484abee82fe 100644
--- a/pkgs/development/python-modules/picologging/default.nix
+++ b/pkgs/development/python-modules/picologging/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     hypothesis
   ];
 
-  pythonImportCheck = [ "picologging" ];
+  pythonImportsCheck = [ "picologging" ];
 
   meta = {
     homepage = "https://github.com/microsoft/picologging";
diff --git a/pkgs/development/python-modules/pycangjie/default.nix b/pkgs/development/python-modules/pycangjie/default.nix
index d35d0b40943f..5554c55ede27 100644
--- a/pkgs/development/python-modules/pycangjie/default.nix
+++ b/pkgs/development/python-modules/pycangjie/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     sqlite
   ];
 
-  pythonImportCheck = [ "cangjie" ];
+  pythonImportsCheck = [ "cangjie" ];
 
   # `buildPythonApplication` skips checkPhase
   postInstallCheck = ''
diff --git a/pkgs/development/python-modules/python-poppler/default.nix b/pkgs/development/python-modules/python-poppler/default.nix
index 85609035f009..d817dccfae79 100644
--- a/pkgs/development/python-modules/python-poppler/default.nix
+++ b/pkgs/development/python-modules/python-poppler/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonImportCheck = [ "poppler" ];
+  pythonImportsCheck = [ "poppler" ];
 
   meta = {
     description = "Python binding to poppler-cpp";
diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
index 0edd0eadd776..d8dbd3a8d680 100644
--- a/pkgs/development/python-modules/qtile-bonsai/default.nix
+++ b/pkgs/development/python-modules/qtile-bonsai/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     "tests/integration/test_widget.py"
   ];
 
-  pythonImportCheck = [ "qtile_bonsai" ];
+  pythonImportsCheck = [ "qtile_bonsai" ];
 
   meta = {
     changelog = "https://github.com/aravinda0/qtile-bonsai/releases/tag/${version}";
