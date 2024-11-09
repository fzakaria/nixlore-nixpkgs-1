From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] python3Packages.django-huey: init at 1.2.1
Date: Sat, 09 Nov 2024 20:02:16 +0000
Message-ID: <354836.patch.68a8544af726@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/68a8544af726c33b567a895f509deabc8ef5cee7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-huey/default.nix    | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-huey/default.nix

diff --git a/pkgs/development/python-modules/django-huey/default.nix b/pkgs/development/python-modules/django-huey/default.nix
new file mode 100644
index 000000000000..f04413535687
--- /dev/null
+++ b/pkgs/development/python-modules/django-huey/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  huey,
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-huey";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gaiacoop";
+    repo = "django-huey";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-O135Gi3al+IskMLoEegav2v66zNpu8S5DeiguHPla9k=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+    huey
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  pytestFlagsArray = [
+    "tests/tests_*.py"
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="tests.settings.base"
+  '';
+
+  # Requires django working to import, so don't run pythonImportsCheck
+
+  meta = {
+    changelog = "https://github.com/gaiacoop/django-huey/releases/tag/v${version}";
+    description = "Django integration for huey task queue that supports multi queue management";
+    homepage = "https://github.com/gaiacoop/django-huey";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 059c08488685..64143868dc09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3507,6 +3507,8 @@ self: super: with self; {
 
   django-htmx = callPackage ../development/python-modules/django-htmx { };
 
+  django-huey = callPackage ../development/python-modules/django-huey { };
+
   django-i18nfield = callPackage ../development/python-modules/django-i18nfield { };
 
   django-import-export = callPackage ../development/python-modules/django-import-export { };
