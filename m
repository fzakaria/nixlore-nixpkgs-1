From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.cripsy-bootstrap5: rename from django-crispy-bootstrap5
Date: Thu, 12 Jun 2025 02:56:08 +0000
Message-ID: <416022.patch.0d5b5c6213e2@nixpkgs.nixlore.dev>
In-Reply-To: <416022@nixpkgs.nixlore.dev>
References: <416022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416022/commits/0d5b5c6213e27a50ce735bc12db29ef351148cc1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former is what the package is called on PyPI.
---
 .../crispy-bootstrap5/default.nix             | 45 +++++++++++++++++++
 .../django-crispy-bootstrap5/default.nix      | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 48 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/python-modules/crispy-bootstrap5/default.nix
 delete mode 100644 pkgs/development/python-modules/django-crispy-bootstrap5/default.nix

diff --git a/pkgs/development/python-modules/crispy-bootstrap5/default.nix b/pkgs/development/python-modules/crispy-bootstrap5/default.nix
new file mode 100644
index 000000000000..2a7f01e9d360
--- /dev/null
+++ b/pkgs/development/python-modules/crispy-bootstrap5/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  setuptools,
+  pytestCheckHook,
+  pytest-django,
+  django-crispy-forms,
+}:
+
+buildPythonPackage rec {
+  pname = "crispy-bootstrap5";
+  version = "2025.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-crispy-forms";
+    repo = "crispy-bootstrap5";
+    tag = version;
+    hash = "sha256-/WQ6GgwhIdFI/515WU2X0EPR0i9nplR7QDa/fBINJLU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    django-crispy-forms
+  ];
+
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "crispy_bootstrap5" ];
+
+  meta = with lib; {
+    description = "Bootstrap 5 template pack for django-crispy-forms";
+    homepage = "https://github.com/django-crispy-forms/crispy-bootstrap5";
+    changelog = "https://github.com/django-crispy-forms/crispy-bootstrap5/blob/${src.tag}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/development/python-modules/django-crispy-bootstrap5/default.nix b/pkgs/development/python-modules/django-crispy-bootstrap5/default.nix
deleted file mode 100644
index bc84ccbd4b74..000000000000
--- a/pkgs/development/python-modules/django-crispy-bootstrap5/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  django,
-  setuptools,
-  pytestCheckHook,
-  pytest-django,
-  django-crispy-forms,
-}:
-
-buildPythonPackage rec {
-  pname = "django-crispy-bootstrap5";
-  version = "2025.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "django-crispy-forms";
-    repo = "crispy-bootstrap5";
-    tag = version;
-    hash = "sha256-/WQ6GgwhIdFI/515WU2X0EPR0i9nplR7QDa/fBINJLU=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    django
-    django-crispy-forms
-  ];
-
-  nativeCheckInputs = [
-    pytest-django
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "crispy_bootstrap5" ];
-
-  meta = with lib; {
-    description = "Bootstrap 5 template pack for django-crispy-forms";
-    homepage = "https://github.com/django-crispy-forms/crispy-bootstrap5";
-    changelog = "https://github.com/django-crispy-forms/crispy-bootstrap5/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ onny ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4ee3a066659f..1b1124c03333 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -198,6 +198,7 @@ mapAliases ({
   django_contrib_comments = django-contrib-comments; # added 2023-07-25
   django-crispy-bootstrap3 = crispy-bootstrap3; # added 2025-06-11
   django-crispy-bootstrap4 = crispy-bootstrap4; # added 2025-06-11
+  django-crispy-bootstrap5 = crispy-bootstrap5; # added 2025-06-11
   django-crontab = throw "django-crontabe has been removed beacause it is unmaintained since 2018"; # added 2024-08-21
   django-discover-runner = throw "django-discover-runner was removed because it is no longer maintained."; # added 2022-11-21
   django_environ = django-environ; # added 2021-12-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e7f77675b68..7681d243d8f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2983,6 +2983,8 @@ self: super: with self; {
 
   crispy-bootstrap4 = callPackage ../development/python-modules/crispy-bootstrap4 { };
 
+  crispy-bootstrap5 = callPackage ../development/python-modules/crispy-bootstrap5 { };
+
   crochet = callPackage ../development/python-modules/crochet { };
 
   crocoddyl = toPythonModule (
@@ -3741,8 +3743,6 @@ self: super: with self; {
 
   django-countries = callPackage ../development/python-modules/django-countries { };
 
-  django-crispy-bootstrap5 = callPackage ../development/python-modules/django-crispy-bootstrap5 { };
-
   django-crispy-forms = callPackage ../development/python-modules/django-crispy-forms { };
 
   django-crossdomainmedia = callPackage ../development/python-modules/django-crossdomainmedia { };
