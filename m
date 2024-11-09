From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] python3Packages.bx-django-utils: init at 81
Date: Sat, 09 Nov 2024 20:02:17 +0000
Message-ID: <354836.patch.c8f091ebc8b1@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/c8f091ebc8b10c55fa1c4f311f8683c6217978e7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bx-django-utils/default.nix               | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/bx-django-utils/default.nix

diff --git a/pkgs/development/python-modules/bx-django-utils/default.nix b/pkgs/development/python-modules/bx-django-utils/default.nix
new file mode 100644
index 000000000000..9897c36d678c
--- /dev/null
+++ b/pkgs/development/python-modules/bx-django-utils/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  django,
+  python-stdnum,
+  bx-py-utils,
+  pytestCheckHook,
+  pytest-django,
+  model-bakery,
+  typeguard,
+  playwright,
+  django-debug-toolbar,
+  django-polymorphic,
+  lxml,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "bx-django-utils";
+  version = "81";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "boxine";
+    repo = "bx_django_utils";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xXiyPBzsvzrKbLcRVVNLNhVSuEJx1Ek0w4X3z2BMnDI=";
+  };
+
+  postPatch = ''
+    substituteInPlace bx_django_utils_tests/tests/test_translation.py \
+      --replace-fail "assertQuerysetEqual" "assertQuerySetEqual"
+  '';
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    django
+    python-stdnum
+    bx-py-utils
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    model-bakery
+    typeguard
+    playwright
+    django-debug-toolbar
+    django-polymorphic
+    lxml
+    beautifulsoup4
+  ];
+
+  disabledTestPaths = [
+    # playwright._impl._errors.Error: It looks like you are using Playwright Sync API inside the asyncio loop.
+    # Please use the Async API instead.
+    "bx_django_utils_tests/tests/test_playwright_helper.py"
+    "bx_django_utils_tests/tests/test_user_timezone/test_admin.py"
+    # No need to test meta things such as project setup and the readme
+    "bx_django_utils_tests/tests/test_project_setup.py"
+    "bx_django_utils_tests/tests/test_readme.py"
+
+    "bx_django_utils_tests/tests/test_doctests.py"
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="bx_django_utils_tests.test_project.settings"
+    export SKIP_TEST_MIGRATION=true
+  '';
+
+  pythonImportsCheck = [ "bx_django_utils" ];
+
+  meta = {
+    description = "Various Django utility functions";
+    homepage = "https://github.com/boxine/bx_django_utils";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64143868dc09..8e51891aa3c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1978,6 +1978,8 @@ self: super: with self; {
 
   busypie = callPackage ../development/python-modules/busypie { };
 
+  bx-django-utils = callPackage ../development/python-modules/bx-django-utils { };
+
   bx-py-utils = callPackage ../development/python-modules/bx-py-utils { };
 
   bx-python = callPackage ../development/python-modules/bx-python { };
