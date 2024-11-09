From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/34] python3Packages.manageprojects: init at 0.19.2
Date: Sat, 09 Nov 2024 20:02:25 +0000
Message-ID: <354836.patch.558d85a584d5@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/558d85a584d539d388b7b27e7804f27bbbfd99f3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manageprojects/default.nix | 121 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 123 insertions(+)
 create mode 100644 pkgs/development/python-modules/manageprojects/default.nix

diff --git a/pkgs/development/python-modules/manageprojects/default.nix b/pkgs/development/python-modules/manageprojects/default.nix
new file mode 100644
index 000000000000..faecae06664d
--- /dev/null
+++ b/pkgs/development/python-modules/manageprojects/default.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  cli-base-utilities,
+  cookiecutter,
+  tomlkit,
+  editorconfig,
+  darker,
+  flynt,
+  isort,
+  pygments,
+  autoflake,
+  pyflakes,
+  autopep8,
+  flake8,
+  flake8-bugbear,
+  pyupgrade,
+  refurb,
+  codespell,
+  mypy,
+  click,
+  rich-click,
+  rich,
+  pytestCheckHook,
+  python-gnupg,
+  bx-py-utils,
+  urllib3,
+  pip-tools,
+  typeguard,
+  gitMinimal,
+}:
+
+buildPythonPackage rec {
+  pname = "manageprojects";
+  version = "0.19.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jedie";
+    repo = "manageprojects";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ghNx1QngHr9ZV1Y+lJpw6DLpfiUBF/2zRif84qcktCQ=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    cookiecutter
+    tomlkit
+    editorconfig
+    darker
+    flynt
+    isort
+    pygments
+    autoflake
+    pyflakes
+    autopep8
+    flake8
+    flake8-bugbear
+    pyupgrade
+    refurb
+    codespell
+    mypy
+    # Disabling checks prevents a dependency loop since these packages depend on eachother
+    (cli-base-utilities.overridePythonAttrs { doCheck = false; })
+    click
+    rich-click
+    rich
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    python-gnupg
+    bx-py-utils
+    urllib3
+    pip-tools
+    typeguard
+    gitMinimal
+  ];
+
+  disabledTests = [
+    # Require network access
+    "test_start_managed_project"
+    "test_get_repo_path"
+
+    # Requires source to be a git dir, which isn't the case in Nix's build environment.
+    "test_readme_history"
+    "test_get_git_info"
+    "test_up2date_docs"
+
+    # AssertionError
+    "test_build"
+    "test_install"
+    "test_get_config"
+    "test_format_one_file"
+
+    # typeguard.TypeCheckError
+    "test_happy_path"
+
+    # FileNotFoundError
+    "test_code_style"
+    "test_version"
+  ];
+
+  pythonImportsCheck = [ "manageprojects" ];
+
+  meta = {
+    description = "Helper to develop Django projects";
+    homepage = "https://github.com/jedie/manage_django_project";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a11a81b3c11f..743beab3ace5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7847,6 +7847,8 @@ self: super: with self; {
 
   mamba-ssm = callPackage ../development/python-modules/mamba-ssm { };
 
+  manageprojects = callPackage ../development/python-modules/manageprojects { };
+
   managesieve = callPackage ../development/python-modules/managesieve { };
 
   mando = callPackage ../development/python-modules/mando { };
