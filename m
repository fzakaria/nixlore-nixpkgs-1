From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] python3Packages.{django-tools,manage-django-project}: init
Date: Sat, 09 Nov 2024 20:02:37 +0000
Message-ID: <354836.patch.2e2f1df613ae@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/2e2f1df613aeac97a06b16680ea29d19a8cfae4d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These depend on each other, so both are added here to ensure evaluation
never breaks.

python3Packages.django-tools: init at 0.56.2
python3Packages.manage-django-project: init at 0.8.0
---
 .../python-modules/django-tools/default.nix   | 101 +++++++++++++++
 .../manage-django-project/default.nix         | 121 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   4 +
 3 files changed, 226 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-tools/default.nix
 create mode 100644 pkgs/development/python-modules/manage-django-project/default.nix

diff --git a/pkgs/development/python-modules/django-tools/default.nix b/pkgs/development/python-modules/django-tools/default.nix
new file mode 100644
index 000000000000..ba692adbf888
--- /dev/null
+++ b/pkgs/development/python-modules/django-tools/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  django,
+  colorlog,
+  gunicorn,
+  icdiff,
+  pprintpp,
+  bleach,
+  bx-py-utils,
+  bx-django-utils,
+  pytestCheckHook,
+  pytest-django,
+  django-parler,
+  beautifulsoup4,
+  pillow,
+  cli-base-utilities,
+  manage-django-project,
+  pip,
+  pip-tools,
+  model-bakery,
+  django-override-storage,
+  typeguard,
+}:
+
+buildPythonPackage rec {
+  pname = "django-tools";
+  version = "0.56.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jedie";
+    repo = "django-tools";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9f7rH4SH8b7NA+O8/DnconlrcgS+GEd68dBQLQqB0T4=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    django
+    colorlog
+    gunicorn
+    icdiff
+    pprintpp
+    bleach
+    bx-py-utils
+    bx-django-utils
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    django-parler
+    beautifulsoup4
+    pillow
+    cli-base-utilities
+    manage-django-project
+    pip
+    pip-tools
+    model-bakery
+    django-override-storage
+    typeguard
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="django_tools_project.settings.tests"
+    export HOME=$(mktemp -d)
+  '';
+
+  disabledTests = [
+    # Tries to find binaries or scripts in non-existant directories
+    "test_code_style"
+    "test_version"
+    "test_manage"
+
+    # Wants access to /etc
+    "test_doctests"
+
+    # Tries to install packages, which requires internet
+    "test_database_info"
+    "test_run_testserver_invalid_addr"
+    "test_run_testserver_help"
+    "test_nice_diffsettings"
+    "test_help"
+    "test_excepted_exit_code"
+  ];
+
+  pythonImportsCheck = [ "django_tools" ];
+
+  meta = {
+    description = "Miscellaneous tools for Django based projects";
+    homepage = "https://github.com/jedie/django-tools";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/development/python-modules/manage-django-project/default.nix b/pkgs/development/python-modules/manage-django-project/default.nix
new file mode 100644
index 000000000000..b0cd4de8410d
--- /dev/null
+++ b/pkgs/development/python-modules/manage-django-project/default.nix
@@ -0,0 +1,121 @@
+{
+  python,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  django,
+  django-tools,
+  cli-base-utilities,
+  manageprojects,
+  bx-py-utils,
+  django-rich,
+  cmd2,
+  pytestCheckHook,
+  pytest-django,
+  cmd2-ext-test,
+  typeguard,
+  pip,
+  pip-tools,
+  coverage,
+  tox,
+  darker,
+  flake8,
+  pip-audit,
+}:
+
+buildPythonPackage rec {
+  pname = "manage-django-project";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jedie";
+    repo = "manage_django_project";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-HkosxxFsX5juqKqwbF+2jTCsiKa1Y+zADFjxdlRBBVk=";
+  };
+
+  postPatch = ''
+    substituteInPlace manage_django_project/tests/test_command_coverage.py \
+    manage_django_project/tests/test_command_tox.py \
+    manage_django_project/tests/test_command_update_test_snapshot_files.py \
+      --replace-fail '.../bin/coverage' '${coverage}/bin/coverage'
+
+    substituteInPlace manage_django_project/tests/test_command_install.py \
+    manage_django_project/tests/test_command_update_req_basic_update_req_1.snapshot.json \
+      --replace-fail '.../bin/pip' '${pip}/bin/pip'
+
+    substituteInPlace manage_django_project/tests/test_command_safety.py \
+      --replace-fail '.../bin/pip-audit' '${lib.getExe pip-audit}'
+
+    substituteInPlace manage_django_project/tests/test_command_tox.py \
+    manage_django_project/tests/test_command_update_test_snapshot_files.py \
+      --replace-fail '.../bin/python' '${lib.getExe python}'
+
+    substituteInPlace manage_django_project/tests/test_command_code_style.py \
+      --replace-fail '.../bin/darker' '${lib.getExe darker}' \
+      --replace-fail '.../bin/flake8' '${lib.getExe flake8}'
+
+    substituteInPlace manage_django_project/tests/test_command_update_req.py \
+      --replace-fail '.../bin/pip-sync' '${pip-tools}/bin/pip-sync'
+  '';
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    django
+    # Disable checks so that we don't dependency loop
+    # Since django-tools depends on this package circularly
+    # Do the same for cli-base-utilities so that we don't get dependency conflicts with cli-base-utilities from manageprojects
+    (django-tools.overridePythonAttrs { doCheck = false; })
+    (cli-base-utilities.overridePythonAttrs { doCheck = false; })
+    manageprojects
+    bx-py-utils
+    django-rich
+    cmd2
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    cmd2-ext-test
+    typeguard
+    pip
+    pip-tools
+    coverage
+    tox
+    darker
+    flake8
+    pip-audit
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE="manage_django_project_example.settings.tests"
+  '';
+
+  disabledTests = [
+    # Requires source to be a git repo
+    "test_readme_history"
+    # Want called binaries to be in python's path, not the packages' path.
+    "test_basic_code_style"
+    "test_basic_tox"
+    "test_basic_update_req"
+    "test_code_style"
+    "test_happy_path"
+    "test_manage_py_call"
+    "test_project_info"
+    "test_update_test_snapshot_files"
+  ];
+
+  pythonImportsCheck = [ "manage_django_project" ];
+
+  meta = {
+    description = "Helper to develop Django projects";
+    homepage = "https://github.com/jedie/manage_django_project";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb6244c8b42e..ac961d5013d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3713,6 +3713,8 @@ self: super: with self; {
 
   django-tinymce = callPackage ../development/python-modules/django-tinymce { };
 
+  django-tools = callPackage ../development/python-modules/django-tools { };
+
   django-treebeard = callPackage ../development/python-modules/django-treebeard { };
 
   django-two-factor-auth = callPackage ../development/python-modules/django-two-factor-auth { };
@@ -7861,6 +7863,8 @@ self: super: with self; {
 
   mamba-ssm = callPackage ../development/python-modules/mamba-ssm { };
 
+  manage-django-project = callPackage ../development/python-modules/manage-django-project { };
+
   manageprojects = callPackage ../development/python-modules/manageprojects { };
 
   managesieve = callPackage ../development/python-modules/managesieve { };
