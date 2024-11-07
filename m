From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.djangocms-text-ckeditor: init at 5.1.6
Date: Thu, 07 Nov 2024 07:42:57 +0000
Message-ID: <354163.patch.88890306fe58@nixpkgs.nixlore.dev>
In-Reply-To: <354163@nixpkgs.nixlore.dev>
References: <354163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354163/commits/88890306fe58a4e1ef1fe26f4314ca1789f2bfac
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangocms-text-ckeditor/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/djangocms-text-ckeditor/default.nix

diff --git a/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix b/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
new file mode 100644
index 000000000000..006ff490534c
--- /dev/null
+++ b/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  pytestCheckHook,
+  setuptools,
+  html5lib,
+  pillow,
+  django-cms,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "djangocms-text-ckeditor";
+  version = "5.1.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "djangocms_text_ckeditor";
+    hash = "sha256-ow2S4FJkO037QUkAf3FheVl2O4BaLw1PSSCVRBhlRX0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django-cms
+    html5lib
+    pillow
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="tests.settings"
+  '';
+
+  # Tests require module "djangocms-helper" which is not yet packaged
+  doCheck = false;
+
+  pythonImportCheck = [ "djangocms_text_ckeditor" ];
+
+  meta = {
+    description = "Text Plugin for django CMS using CKEditor 4";
+    homepage = "https://github.com/django-cms/djangocms-text-ckeditor";
+    changelog = "https://github.com/django-cms/djangocms-text-ckeditor/blob/${version}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebe72fdbb1f8..85e07eee808c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3321,6 +3321,8 @@ self: super: with self; {
 
   djangocms-admin-style = callPackage ../development/python-modules/djangocms-admin-style { };
 
+  djangocms-text-ckeditor = callPackage ../development/python-modules/djangocms-text-ckeditor { };
+
   django-admin-datta = callPackage ../development/python-modules/django-admin-datta { };
 
   django-admin-sortable2 = callPackage ../development/python-modules/django-admin-sortable2 { };
