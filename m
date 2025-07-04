From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.dynaconf: init at 3.2.11
Date: Fri, 04 Jul 2025 02:07:02 +0000
Message-ID: <422258.patch.7dc6f0653ce2@nixpkgs.nixlore.dev>
In-Reply-To: <422258@nixpkgs.nixlore.dev>
References: <422258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422258/commits/7dc6f0653ce2040593119fb2dbd4c74424212ed1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dynaconf/default.nix       | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/dynaconf/default.nix

diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
new file mode 100644
index 000000000000..c8540ba39bb0
--- /dev/null
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  ansible-core,
+  boto3,
+  commentjson,
+  configobj,
+  django,
+  django-debug-toolbar,
+  flask,
+  hvac,
+  ipython,
+  pytest-cov-stub,
+  pytest-mock,
+  pytest-xdist,
+  pytestCheckHook,
+  python-dotenv,
+  radon,
+  toml,
+  tox,
+  versionCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "dynaconf";
+  version = "3.2.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dynaconf";
+    repo = "dynaconf";
+    tag = version;
+    hash = "sha256-9E9us6niUtPJkZ89uKXz6wByoEERwxS/xW5qvkIXIhQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ ansible-core ];
+
+  nativeCheckInputs = [
+    boto3
+    commentjson
+    configobj
+    django
+    django-debug-toolbar
+    flask
+    hvac
+    ipython
+    pytest-cov-stub
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+    python-dotenv
+    radon
+    toml
+    tox
+    versionCheckHook
+  ];
+
+  disabledTestPaths = [
+    # import file mismatch
+    # imported module 'app_test' has this __file__ attribute:
+    # /build/source/tests_functional/issues/1005-key-type-error/app_test.py
+    # which is not the same as the test file we want to collect:
+    # /build/source/tests_functional/issues/994_validate_on_update_fix/app_test.py
+    "tests_functional/django_pytest_pure/app/tests"
+    "tests_functional/issues/575_603_666_690__envvar_with_template_substitution/app_test.py"
+    "tests_functional/issues/658_nested_envvar_override/app_test.py"
+    "tests_functional/issues/835_926_enable-merge-equal-false/app_test.py"
+    "tests_functional/issues/994_validate_on_update_fix/app_test.py"
+    "tests_functional/pytest_example/app/tests"
+    "tests_functional/pytest_example/flask/tests"
+    # flask.cli.NoAppException: Failed to find Flask application or factory in module 'app'
+    # Use 'app:name' to specify one
+    "tests/test_cli.py"
+    # sqlite3.OperationalError: no such table: auth_user
+    "tests_functional/django_pytest/app/tests/test_app.py::test_admin_user"
+    # unable connect port
+    "tests/test_redis.py"
+    # need docker
+    "tests/test_vault.py"
+  ];
+
+  # django.core.exceptions.ImproperlyConfigured: Requested setting LOGGING_CONFIG
+  # but settings are not configured
+  env.DJANGO_SETTINGS_MODULE = "project.settings";
+
+  pythonImportsCheck = [ "dynaconf" ];
+
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Dynamic configurator for Python Project";
+    homepage = "https://github.com/dynaconf/dynaconf";
+    changelog = "https://github.com/dynaconf/dynaconf/blob/${src.tag}/CHANGELOG.md";
+    mainProgram = "dynaconf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 324afdf61bbe..9d4312ff9e4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4396,6 +4396,8 @@ self: super: with self; {
 
   dyn = callPackage ../development/python-modules/dyn { };
 
+  dynaconf = callPackage ../development/python-modules/dynaconf { };
+
   dynalite-devices = callPackage ../development/python-modules/dynalite-devices { };
 
   dynalite-panel = callPackage ../development/python-modules/dynalite-panel { };
