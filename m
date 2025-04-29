From: "Philippe Laflamme" <philippe.laflamme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: refactor hatch derivation to allow plugins
Date: Tue, 29 Apr 2025 04:35:31 +0000
Message-ID: <402730.patch.b8e5d8a94a45@nixpkgs.nixlore.dev>
In-Reply-To: <402730@nixpkgs.nixlore.dev>
References: <402730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402730/commits/b8e5d8a94a45b8a3ed3c4d58c0f0d1f8cbe56c7a
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the hatch documentation, hatch plugings must be installed in the
hatch environment itself: https://hatch.pypa.io/1.13/plugins/about/#hatch

This PR adds the ability to install plugins along with hatch. It is
basically a copy-paste of how poetry does the same.

This also adds the hatch-pip-compile plugin.
---
 pkgs/by-name/ha/hatch/package.nix             | 228 ++++--------------
 .../ha/hatch/plugins/hatch-pip-compile.nix    |  41 ++++
 pkgs/by-name/ha/hatch/unwrapped.nix           | 183 ++++++++++++++
 3 files changed, 271 insertions(+), 181 deletions(-)
 create mode 100644 pkgs/by-name/ha/hatch/plugins/hatch-pip-compile.nix
 create mode 100644 pkgs/by-name/ha/hatch/unwrapped.nix

diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index 2a26b7173f88..937601b14573 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -1,183 +1,49 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
-  replaceVars,
-  git,
-  cargo,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-  darwin,
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "hatch";
-  version = "1.14.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pypa";
-    repo = "hatch";
-    tag = "hatch-v${version}";
-    hash = "sha256-101R5x4jAfMYrdE3OWWqGmkPWRI9rSMYr+Lye9NCbA4=";
-  };
-
-  patches = [ (replaceVars ./paths.patch { uv = lib.getExe python3Packages.uv; }) ];
-
-  build-system = with python3Packages; [
-    hatchling
-    hatch-vcs
-  ];
-
-  pythonRemoveDeps = [ "uv" ];
-
-  dependencies = with python3Packages; [
-    click
-    hatchling
-    httpx
-    hyperlink
-    keyring
-    packaging
-    pexpect
-    platformdirs
-    rich
-    shellingham
-    tomli-w
-    tomlkit
-    userpath
-    virtualenv
-    zstandard
-  ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      binary
-      git
-      pytestCheckHook
-      pytest-mock
-      pytest-xdist
-      setuptools
-    ]
-    ++ [
-      cargo
-      versionCheckHook
-      writableTmpDirAsHomeHook
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.ps
-    ];
-
-  versionCheckProgramArg = "--version";
-
-  pytestFlagsArray =
-    [
-      # AssertionError on the version metadata
-      # https://github.com/pypa/hatch/issues/1877
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
-      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
-      "--deselect=tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Dependency/versioning errors in the CLI tests, only seem to show up on Darwin
-      # https://github.com/pypa/hatch/issues/1893
-      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_pip"
-      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_uv"
-      "--deselect=tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"
-      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
-      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
-      "--deselect=tests/cli/run/test_run.py::test_dependency_hash_checking"
-      "--deselect=tests/cli/run/test_run.py::test_sync_dependencies"
-      "--deselect=tests/cli/run/test_run.py::test_sync_project_dependencies"
-      "--deselect=tests/cli/run/test_run.py::test_sync_project_features"
-      "--deselect=tests/cli/version/test_version.py::test_no_compatibility_check_if_exists"
-    ];
-
-  disabledTests =
-    [
-      # AssertionError: assert (1980, 1, 2, 0, 0, 0) == (2020, 2, 2, 0, 0, 0)
-      "test_default"
-      "test_editable_default"
-      "test_editable_default_extra_dependencies"
-      "test_editable_default_force_include"
-      "test_editable_default_force_include_option"
-      "test_editable_default_symlink"
-      "test_editable_exact"
-      "test_editable_exact_extra_dependencies"
-      "test_editable_exact_force_include"
-      "test_editable_exact_force_include_build_data_precedence"
-      "test_editable_exact_force_include_option"
-      "test_editable_pth"
-      "test_explicit_path"
-
-      # Loosen hatchling runtime version dependency
-      "test_core"
-      # New failing
-      "test_guess_variant"
-      "test_open"
-      "test_no_open"
-      "test_uv_env"
-      "test_pyenv"
-      "test_pypirc"
-      # Relies on FHS
-      # Could not read ELF interpreter from any of the following paths: /bin/sh, /usr/bin/env, /bin/dash, /bin/ls
-      "test_new_selected_python"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # This test assumes it is running on macOS with a system shell on the PATH.
-      # It is not possible to run it in a nix build using a /nix/store shell.
-      # See https://github.com/pypa/hatch/pull/709 for the relevant code.
-      "test_populate_default_popen_kwargs_executable"
-
-      # Those tests fail because the final wheel is named '...2-macosx_11_0_arm64.whl' instead of
-      # '...2-macosx_14_0_arm64.whl'
-      "test_macos_archflags"
-      "test_macos_max_compat"
-
-      # https://github.com/pypa/hatch/issues/1942
-      "test_features"
-      "test_sync_dynamic_dependencies"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "test_resolve" ];
-
-  disabledTestPaths =
-    [
-      # ModuleNotFoundError: No module named 'hatchling.licenses.parse'
-      # https://github.com/pypa/hatch/issues/1850
-      "tests/backend/licenses/test_parse.py"
-      "tests/backend/licenses/test_supported.py"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # AssertionError: assert [call('test h...2p32/bin/sh')] == [call('test h..., shell=True)]
-      # At index 0 diff:
-      #    call('test hatch-test.py3.10', shell=True, executable='/nix/store/b34ianga4diikh0kymkpqwmvba0mmzf7-bash-5.2p32/bin/sh')
-      # != call('test hatch-test.py3.10', shell=True)
-      "tests/cli/fmt/test_fmt.py"
-      "tests/cli/test/test_test.py"
-    ];
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "hatch-v([0-9.]+)"
-      ];
+{ lib, python3 }:
+let
+  newPackageOverrides =
+    self: super:
+    {
+      hatch = self.callPackage ./unwrapped.nix { };
+    }
+    // (plugins self);
+
+  python = python3.override (old: {
+    self = python;
+    packageOverrides = lib.composeManyExtensions (
+      (if old ? packageOverrides then [ old.packageOverrides ] else [ ]) ++ [ newPackageOverrides ]
+    );
+  });
+
+  plugins =
+    ps: with ps; {
+      hatch-pip-compile = callPackage ./plugins/hatch-pip-compile.nix { };
     };
-  };
 
-  meta = {
-    description = "Modern, extensible Python project manager";
-    homepage = "https://hatch.pypa.io/latest/";
-    changelog = "https://github.com/pypa/hatch/blob/hatch-v${version}/docs/history/hatch.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ onny ];
-    mainProgram = "hatch";
-  };
-}
+  # selector is a function mapping pythonPackages to a list of plugins
+  # e.g. hatch.withPlugins (ps: with ps; [ hatch-pip-compile ])
+  withPlugins =
+    selector:
+    let
+      selected = selector (plugins python.pkgs);
+    in
+    python.pkgs.toPythonApplication (
+      python.pkgs.hatch.overridePythonAttrs (old: {
+        dependencies = old.dependencies ++ selected;
+
+        # save some build time when adding plugins by disabling tests
+        doCheck = selected == [ ];
+
+        # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+        # when used in nix-shell.
+        postFixup = ''
+          rm $out/nix-support/propagated-build-inputs
+        '';
+
+        passthru = {
+          plugins = plugins python.pkgs;
+          inherit withPlugins python;
+        };
+      })
+    );
+in
+withPlugins (ps: [ ])
diff --git a/pkgs/by-name/ha/hatch/plugins/hatch-pip-compile.nix b/pkgs/by-name/ha/hatch/plugins/hatch-pip-compile.nix
new file mode 100644
index 000000000000..dad5cc91e6c3
--- /dev/null
+++ b/pkgs/by-name/ha/hatch/plugins/hatch-pip-compile.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  hatchling,
+  click,
+  hatch,
+  pip-tools,
+  rich,
+}:
+buildPythonPackage rec {
+  pname = "hatch-pip-compile";
+  version = "1.11.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "juftin";
+    repo = "hatch-pip-compile";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yZNkrdZJfFi8fdetG1Us6O5Yf+/ovWFJuRiIbjWHneE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    hatch
+    pip-tools
+    rich
+  ];
+
+  meta = {
+    description = "hatch plugin to use pip-compile (or uv) to manage project dependencies and lockfiles";
+    homepage = "http://juftin.com/hatch-pip-compile/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/by-name/ha/hatch/unwrapped.nix b/pkgs/by-name/ha/hatch/unwrapped.nix
new file mode 100644
index 000000000000..2a26b7173f88
--- /dev/null
+++ b/pkgs/by-name/ha/hatch/unwrapped.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  replaceVars,
+  git,
+  cargo,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  darwin,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "hatch";
+  version = "1.14.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = "hatch";
+    tag = "hatch-v${version}";
+    hash = "sha256-101R5x4jAfMYrdE3OWWqGmkPWRI9rSMYr+Lye9NCbA4=";
+  };
+
+  patches = [ (replaceVars ./paths.patch { uv = lib.getExe python3Packages.uv; }) ];
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-vcs
+  ];
+
+  pythonRemoveDeps = [ "uv" ];
+
+  dependencies = with python3Packages; [
+    click
+    hatchling
+    httpx
+    hyperlink
+    keyring
+    packaging
+    pexpect
+    platformdirs
+    rich
+    shellingham
+    tomli-w
+    tomlkit
+    userpath
+    virtualenv
+    zstandard
+  ];
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      binary
+      git
+      pytestCheckHook
+      pytest-mock
+      pytest-xdist
+      setuptools
+    ]
+    ++ [
+      cargo
+      versionCheckHook
+      writableTmpDirAsHomeHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.ps
+    ];
+
+  versionCheckProgramArg = "--version";
+
+  pytestFlagsArray =
+    [
+      # AssertionError on the version metadata
+      # https://github.com/pypa/hatch/issues/1877
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_all"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
+      "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
+      "--deselect=tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Dependency/versioning errors in the CLI tests, only seem to show up on Darwin
+      # https://github.com/pypa/hatch/issues/1893
+      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_pip"
+      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_uv"
+      "--deselect=tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"
+      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
+      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
+      "--deselect=tests/cli/run/test_run.py::test_dependency_hash_checking"
+      "--deselect=tests/cli/run/test_run.py::test_sync_dependencies"
+      "--deselect=tests/cli/run/test_run.py::test_sync_project_dependencies"
+      "--deselect=tests/cli/run/test_run.py::test_sync_project_features"
+      "--deselect=tests/cli/version/test_version.py::test_no_compatibility_check_if_exists"
+    ];
+
+  disabledTests =
+    [
+      # AssertionError: assert (1980, 1, 2, 0, 0, 0) == (2020, 2, 2, 0, 0, 0)
+      "test_default"
+      "test_editable_default"
+      "test_editable_default_extra_dependencies"
+      "test_editable_default_force_include"
+      "test_editable_default_force_include_option"
+      "test_editable_default_symlink"
+      "test_editable_exact"
+      "test_editable_exact_extra_dependencies"
+      "test_editable_exact_force_include"
+      "test_editable_exact_force_include_build_data_precedence"
+      "test_editable_exact_force_include_option"
+      "test_editable_pth"
+      "test_explicit_path"
+
+      # Loosen hatchling runtime version dependency
+      "test_core"
+      # New failing
+      "test_guess_variant"
+      "test_open"
+      "test_no_open"
+      "test_uv_env"
+      "test_pyenv"
+      "test_pypirc"
+      # Relies on FHS
+      # Could not read ELF interpreter from any of the following paths: /bin/sh, /usr/bin/env, /bin/dash, /bin/ls
+      "test_new_selected_python"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # This test assumes it is running on macOS with a system shell on the PATH.
+      # It is not possible to run it in a nix build using a /nix/store shell.
+      # See https://github.com/pypa/hatch/pull/709 for the relevant code.
+      "test_populate_default_popen_kwargs_executable"
+
+      # Those tests fail because the final wheel is named '...2-macosx_11_0_arm64.whl' instead of
+      # '...2-macosx_14_0_arm64.whl'
+      "test_macos_archflags"
+      "test_macos_max_compat"
+
+      # https://github.com/pypa/hatch/issues/1942
+      "test_features"
+      "test_sync_dynamic_dependencies"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "test_resolve" ];
+
+  disabledTestPaths =
+    [
+      # ModuleNotFoundError: No module named 'hatchling.licenses.parse'
+      # https://github.com/pypa/hatch/issues/1850
+      "tests/backend/licenses/test_parse.py"
+      "tests/backend/licenses/test_supported.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # AssertionError: assert [call('test h...2p32/bin/sh')] == [call('test h..., shell=True)]
+      # At index 0 diff:
+      #    call('test hatch-test.py3.10', shell=True, executable='/nix/store/b34ianga4diikh0kymkpqwmvba0mmzf7-bash-5.2p32/bin/sh')
+      # != call('test hatch-test.py3.10', shell=True)
+      "tests/cli/fmt/test_fmt.py"
+      "tests/cli/test/test_test.py"
+    ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "hatch-v([0-9.]+)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Modern, extensible Python project manager";
+    homepage = "https://hatch.pypa.io/latest/";
+    changelog = "https://github.com/pypa/hatch/blob/hatch-v${version}/docs/history/hatch.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "hatch";
+  };
+}
