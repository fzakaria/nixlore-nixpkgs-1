From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] python3Packages.cli-base-utilities: init at 0.13.1
Date: Sat, 09 Nov 2024 20:02:27 +0000
Message-ID: <354836.patch.bfdb8c5c3760@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/bfdb8c5c37605a4bd4c46b96d65adf7e5ad681bc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cli-base-utilities/default.nix            | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/cli-base-utilities/default.nix

diff --git a/pkgs/development/python-modules/cli-base-utilities/default.nix b/pkgs/development/python-modules/cli-base-utilities/default.nix
new file mode 100644
index 000000000000..10e79c446ce1
--- /dev/null
+++ b/pkgs/development/python-modules/cli-base-utilities/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  bx-py-utils,
+  tomlkit,
+  tyro,
+  click,
+  rich,
+  rich-click,
+  packaging,
+  python-dateutil,
+  pytestCheckHook,
+  typeguard,
+  urllib3,
+  pre-commit,
+  cfgv,
+  identify,
+  pyyaml,
+  manageprojects,
+  coverage,
+  tox,
+  gitMinimal,
+}:
+
+buildPythonPackage rec {
+  pname = "cli-base-utilities";
+  version = "0.13.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jedie";
+    repo = "cli-base-utilities";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vCTqodXqYPyWNW3HR5m0op8+WoApXLb3c7WZlpirDyk=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    bx-py-utils
+    tomlkit
+    tyro
+    click
+    rich
+    rich-click
+    packaging
+    python-dateutil
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    urllib3
+    typeguard
+    pre-commit
+    cfgv
+    identify
+    pyyaml
+    manageprojects
+    coverage
+    tox
+    gitMinimal
+  ];
+
+  disabledTests = [
+    "test_expand_user"
+    # Requires access to /usr
+    "test_service_control"
+    # Requires source for this package to be a git repo, see below.
+    "test_temp_content_file"
+  ];
+
+  disabledTestPaths = [
+    # Require source of this package to have a .git folder(and thus be a git repo)
+    # which makes fetching the package potentially non-reproducible.
+    # Therefore these tests have to be disabled.
+    "cli_base/cli_tools/tests/test_git.py"
+    "cli_base/cli_tools/tests/test_git_history.py"
+    "cli_base/tests/test_readme_history.py"
+    "cli_base/tests/test_pre_commit.py"
+
+    # Causes `getpwnam()` errors since it can't create new users in the sandbox.
+    "cli_base/tests/test_readme.py"
+    # Doesn't properly find the executables
+    "cli_base/cli_tools/tests/test_code_style.py"
+    "cli_base/cli_tools/tests/test_dev_tools.py"
+    "cli_base/tests/test_project_setup.py"
+    "cli_base/cli_tools/tests/test_mock_rich.py"
+  ];
+
+  pythonImportsCheck = [ "cli_base" ];
+
+  meta = {
+    description = "Helpers to build a CLI program";
+    homepage = "https://github.com/jedie/cli-base-utilities";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 070054ea0e94..973ffd6e66f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2356,6 +2356,8 @@ self: super: with self; {
 
   clf = callPackage ../development/python-modules/clf { };
 
+  cli-base-utilities = callPackage ../development/python-modules/cli-base-utilities { };
+
   cli-ui = callPackage ../development/python-modules/cli-ui { };
 
   clip = callPackage ../development/python-modules/clip { };
