From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] python3Packages.idf-component-manager: init at 2.0.0
Date: Sat, 24 Aug 2024 11:26:31 +0000
Message-ID: <336992.patch.3e59da589c5c@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/3e59da589c5c37aa5cf7c2ee276494ca2df6556c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../idf-component-manager/default.nix         | 112 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/python-modules/idf-component-manager/default.nix

diff --git a/pkgs/development/python-modules/idf-component-manager/default.nix b/pkgs/development/python-modules/idf-component-manager/default.nix
new file mode 100644
index 000000000000..6c9c0c9bac23
--- /dev/null
+++ b/pkgs/development/python-modules/idf-component-manager/default.nix
@@ -0,0 +1,112 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  setuptools,
+  click,
+  colorama,
+  git,
+  jinja2,
+  jsonref,
+  jsonschema,
+  pexpect,
+  pydantic,
+  pydantic-core,
+  pydantic-settings,
+  pyparsing,
+  pytest,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-mock,
+  pyyaml,
+  requests,
+  requests-file,
+  requests-mock,
+  requests-toolbelt,
+  sphinx,
+  sphinxHook,
+  sphinx-click,
+  sphinx-collapse,
+  sphinx-copybutton,
+  sphinx-rtd-theme,
+  sphinx-tabs,
+  stdenv,
+  tqdm,
+  typing-extensions,
+  vcrpy,
+}:
+
+buildPythonPackage rec {
+  pname = "idf-component-manager";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "idf-component-manager";
+    rev = "v${version}";
+    hash = "sha256-kfUIy+xjbHoZjMNFWfgwe+84TEvY8905tJSDUJn50Gs=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    click
+    colorama
+    jsonref
+    pydantic
+    pydantic-core
+    pydantic-settings
+    pyparsing
+    pyyaml
+    requests
+    requests-file
+    requests-toolbelt
+    tqdm
+    typing-extensions
+  ];
+
+  sphinxRoot = "docs/en";
+  nativeBuildInputs = [
+    sphinx
+    sphinxHook
+    sphinx-click
+    sphinx-collapse
+    sphinx-copybutton
+    sphinx-rtd-theme
+    sphinx-tabs
+  ];
+
+  checkInputs = [
+    jinja2
+    jsonschema
+    pexpect
+    pytest
+    pytest-cov
+    pytest-mock
+    requests-mock
+    vcrpy
+  ];
+
+  nativeCheckInputs = lib.optionals stdenv.isLinux [
+    git
+    pytestCheckHook
+  ];
+
+  preCheck = "export XDG_CACHE_HOME=$(mktemp -d)";
+  # Tries to get https://components.espressif.com/api/tokens/current
+  disabledTests = [ "test_no_registry_token_error" ];
+  # bin/compote is not yet in PATH
+  disabledTestPaths = [ "tests/cli/test_compote.py" ];
+
+  pythonImportsCheck = [ "idf_component_manager" ];
+
+  meta = {
+    description = "Tool for installing ESP-IDF components";
+    homepage = "https://github.com/espressif/idf-component-manager";
+    changelog = "https://github.com/espressif/idf-component-manager/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "compote";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a826cd6129c6..4a1da13277d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5902,6 +5902,8 @@ self: super: with self; {
 
   identify = callPackage ../development/python-modules/identify { };
 
+  idf-component-manager = callPackage ../development/python-modules/idf-component-manager { };
+
   idna = callPackage ../development/python-modules/idna { };
 
   idna-ssl = callPackage ../development/python-modules/idna-ssl { };
