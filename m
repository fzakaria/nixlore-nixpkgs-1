From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djangocms-alias: init at 2.0.1
Date: Mon, 11 Nov 2024 09:46:47 +0000
Message-ID: <355167.patch.253959e79937@nixpkgs.nixlore.dev>
In-Reply-To: <355167@nixpkgs.nixlore.dev>
References: <355167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355167/commits/253959e799379cb8ee41e0f6af954bfc57d1471a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangocms-alias/default.nix               | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/djangocms-alias/default.nix

diff --git a/pkgs/development/python-modules/djangocms-alias/default.nix b/pkgs/development/python-modules/djangocms-alias/default.nix
new file mode 100644
index 000000000000..cc5520594597
--- /dev/null
+++ b/pkgs/development/python-modules/djangocms-alias/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  pythonOlder,
+  pytestCheckHook,
+  setuptools,
+  django-parler,
+  django-cms,
+  distutils,
+  pytest-django,
+  beautifulsoup4,
+  python,
+  django-app-helper,
+}:
+
+buildPythonPackage rec {
+  pname = "djangocms-alias";
+  version = "2.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "django-cms";
+    repo = "djangocms-alias";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ZOushwfBMjzlnuY6vHtM6Ge/VotBHaosIhFItmVkqkc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    django-cms
+    django-parler
+  ];
+
+  checkInputs = [
+    beautifulsoup4
+    distutils
+    django-app-helper
+    pytestCheckHook
+    pytest-django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} test_settings.py
+    runHook postCheck
+  '';
+
+  # Disable tests because dependency djangocms-versioning isn't packaged yet.
+  doCheck = false;
+
+  pythonImportCheck = [ "djangocms_alias" ];
+
+  meta = {
+    description = "Lean enterprise content management powered by Django";
+    homepage = "https://django-cms.org";
+    changelog = "https://github.com/django-cms/django-cms/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91e0bd6f7b1b..daabf5a7836d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3323,6 +3323,8 @@ self: super: with self; {
 
   djangocms-text-ckeditor = callPackage ../development/python-modules/djangocms-text-ckeditor { };
 
+  djangocms-alias = callPackage ../development/python-modules/djangocms-alias { };
+
   django-admin-datta = callPackage ../development/python-modules/django-admin-datta { };
 
   django-admin-sortable2 = callPackage ../development/python-modules/django-admin-sortable2 { };
