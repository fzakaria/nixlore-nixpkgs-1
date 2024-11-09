From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] python3Packages.django-charid-field: init at 0.4
Date: Sat, 09 Nov 2024 20:02:13 +0000
Message-ID: <354836.patch.a50f503b8014@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/a50f503b8014eb0a6a3df395036ad67fdf6c356d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-charid-field/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-charid-field/default.nix

diff --git a/pkgs/development/python-modules/django-charid-field/default.nix b/pkgs/development/python-modules/django-charid-field/default.nix
new file mode 100644
index 000000000000..b6fc0d7ad07a
--- /dev/null
+++ b/pkgs/development/python-modules/django-charid-field/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-charid-field";
+  version = "0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "yunojuno";
+    repo = "django-charid-field";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MiEUo12pIfV18F1K5mmYkw7EHn3+sWtzx5jtuQ0BzjY=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  pythonImportsCheck = [ "charidfield" ];
+
+  meta = {
+    changelog = "https://github.com/yunojuno/django-charid-field/blob/v${version}/CHANGELOG";
+    description = "Provides a char-based, prefixable ID field for your Django models";
+    homepage = "https://github.com/yunojuno/django-charid-field";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3202785e0f0..5ef534258f08 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3417,6 +3417,8 @@ self: super: with self; {
 
   django-celery-results = callPackage ../development/python-modules/django-celery-results { };
 
+  django-charid-field = callPackage ../development/python-modules/django-charid-field { };
+
   django-choices-field = callPackage ../development/python-modules/django-choices-field { };
 
   django-ckeditor = callPackage ../development/python-modules/django-ckeditor { };
