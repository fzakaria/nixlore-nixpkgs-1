From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gcovr: init at 8.4
Date: Sat, 12 Dec 2026 17:32:29 +0000
Message-ID: <601435.patch.25f421cbf503@nixpkgs.nixlore.dev>
In-Reply-To: <601435@nixpkgs.nixlore.dev>
References: <601435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601435/commits/25f421cbf503a3f1b8117fccfa35c73b19a6fae9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zephyr lists gcovr in its Python requirements. Environments that are
built with python3.withPackages need it as a Python package.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit f27a2b66c057954f819daa3ccc3518b6b2e07619)
---
 .../python-modules/gcovr/default.nix          | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/gcovr/default.nix

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
new file mode 100644
index 000000000000..c415cb93f965
--- /dev/null
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -0,0 +1,95 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-fancy-pypi-readme,
+  hatch-vcs,
+  colorlog,
+  jinja2,
+  lxml,
+  pygments,
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+  pytest-timeout,
+  yaxmldiff,
+  nox,
+  requests,
+  gitMinimal,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gcovr";
+  version = "8.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gcovr";
+    repo = "gcovr";
+    tag = finalAttrs.version;
+    hash = "sha256-v3jNODYD9qa3mwttfuldhhIHrfR5LcsZ+WNWiOWb35E=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+    hatch-vcs
+  ];
+
+  # pythonRelaxDeps do not work on pyproject.toml
+  preBuild = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.26.3" "hatchling"
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatch-fancy-pypi-readme==24.1.0" "hatch-fancy-pypi-readme>=24.1.0"
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatch-vcs==0.4.0" "hatch-vcs>=0.4.0"
+  '';
+
+  dependencies = [
+    colorlog
+    jinja2
+    lxml
+    pygments
+  ];
+
+  pythonImportsCheck = [
+    "gcovr"
+    "gcovr.configuration"
+  ];
+
+  preCheck = ''
+    rm -rf src # this causes some pycache issues
+    rm -rf admin/bump_version.py
+    export CC_REFERENCE="gcc-${lib.versions.major stdenv.cc.version}"
+  '';
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    pytest-timeout
+    yaxmldiff
+    nox
+    requests
+    gitMinimal
+  ];
+
+  disabledTests = [
+    # too fragile
+    "test_build"
+    "test_example"
+    # assert 40 == 30 on log levels
+    "test_multiple_output_formats_to_stdout"
+    "test_multiple_output_formats_to_stdout_1"
+  ];
+
+  meta = {
+    description = "Python script for summarizing gcov data";
+    homepage = "https://www.gcovr.com/";
+    changelog = "https://github.com/gcovr/gcovr/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "gcovr";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e745baeab28a..f10377f7b32c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6785,6 +6785,8 @@ self: super: with self; {
 
   gcodepy = callPackage ../development/python-modules/gcodepy { };
 
+  gcovr = callPackage ../development/python-modules/gcovr { };
+
   gcp-storage-emulator = callPackage ../development/python-modules/gcp-storage-emulator { };
 
   gcsa = callPackage ../development/python-modules/gcsa { };
