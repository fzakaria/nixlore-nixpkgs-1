From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] xonsh: rewrite with callPackage and new buildPythonPackage
Date: Thu, 13 Feb 2025 22:05:26 +0000
Message-ID: <381874.patch.a229520681ac@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/a229520681acc90fd74805598fb64a698c1b2702
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 247 ++++++++++++++--------------
 1 file changed, 126 insertions(+), 121 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 3992262d873c..677b2f49b2d2 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -1,130 +1,135 @@
 {
   lib,
-  coreutils,
+  buildPythonPackage,
   fetchFromGitHub,
+
+  setuptools,
+  ply,
+  prompt-toolkit,
+  pygments,
+
+  addBinToPathHook,
+  writableTmpDirAsHomeHook,
   gitMinimal,
   glibcLocales,
+  pip,
+  pyte,
+  pytest-mock,
+  pytest-subprocess,
+  pytestCheckHook,
+  requests,
+
+  coreutils,
+
   nix-update-script,
-  pythonPackages,
-  addBinToPathHook,
-  writableTmpDirAsHomeHook,
+  python,
 }:
 
-let
-
-  argset = {
-    pname = "xonsh";
-    version = "0.19.1";
-    pyproject = true;
-
-    # PyPI package ships incomplete tests
-    src = fetchFromGitHub {
-      owner = "xonsh";
-      repo = "xonsh";
-      tag = argset.version;
-      hash = "sha256-20egNKlJjJO1wdy1anApz0ADBnaHPUSqhfrsPe3QQIs=";
-    };
-
-    nativeBuildInputs = with pythonPackages; [
-      setuptools
-      wheel
-    ];
-
-    propagatedBuildInputs = (
-      with pythonPackages;
-      [
-        ply
-        prompt-toolkit
-        pygments
-      ]
-    );
-
-    nativeCheckInputs =
-      [
-        addBinToPathHook
-        gitMinimal
-        glibcLocales
-        writableTmpDirAsHomeHook
-      ]
-      ++ (with pythonPackages; [
-        pip
-        pyte
-        pytest-mock
-        pytest-subprocess
-        pytestCheckHook
-        requests
-      ]);
-
-    disabledTests = [
-      # fails on sandbox
-      "test_colorize_file"
-      "test_loading_correctly"
-      "test_no_command_path_completion"
-      "test_bsd_man_page_completions"
-      "test_xonsh_activator"
-
-      # fails on non-interactive shells
-      "test_capture_always"
-      "test_casting"
-      "test_command_pipeline_capture"
-      "test_dirty_working_directory"
-      "test_man_completion"
-      "test_vc_get_branch"
-      "test_bash_and_is_alias_is_only_functional_alias"
-
-      # flaky tests
-      "test_script"
-      "test_alias_stability"
-      "test_alias_stability_exception"
-      "test_complete_import"
-      "test_subproc_output_format"
-
-      # https://github.com/xonsh/xonsh/issues/5569
-      "test_spec_decorator_alias_output_format"
-
-      # Broken test
-      "test_repath_backslash"
-    ];
-
-    disabledTestPaths = [
-      # fails on sandbox
-      "tests/completers/test_command_completers.py"
-      "tests/shell/test_ptk_highlight.py"
-      # fails on non-interactive shells
-      "tests/prompt/test_gitstatus.py"
-      "tests/completers/test_bash_completer.py"
-    ];
-
-    # https://github.com/NixOS/nixpkgs/issues/248978
-    dontWrapPythonPrograms = true;
-
-    env.LC_ALL = "en_US.UTF-8";
-
-    postPatch = ''
-      sed -i -e 's|/bin/ls|${lib.getExe' coreutils "ls"}|' tests/test_execer.py
-      sed -i -e 's|SHELL=xonsh|SHELL=$out/bin/xonsh|' tests/test_integrations.py
-
-      for script in tests/test_integrations.py scripts/xon.sh $(find -name "*.xsh"); do
-        sed -i -e 's|/usr/bin/env|${lib.getExe' coreutils "env"}|' $script
-      done
-      patchShebangs .
-    '';
-
-    passthru = {
-      shellPath = "/bin/xonsh";
-      python = pythonPackages.python; # To the wrapper
-      wrapper = throw "The top-level xonsh package is now wrapped. Use it directly.";
-      updateScript = nix-update-script { };
-    };
-
-    meta = {
-      homepage = "https://xon.sh/";
-      description = "Python-ish, BASHwards-compatible shell";
-      changelog = "https://github.com/xonsh/xonsh/raw/main/CHANGELOG.rst";
-      license = with lib.licenses; [ bsd3 ];
-      mainProgram = "xonsh";
-      maintainers = with lib.maintainers; [ samlukeyes123 ];
-    };
+buildPythonPackage rec {
+  pname = "xonsh";
+  version = "0.19.1";
+  pyproject = true;
+
+  # PyPI package ships incomplete tests
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xonsh";
+    tag = version;
+    hash = "sha256-20egNKlJjJO1wdy1anApz0ADBnaHPUSqhfrsPe3QQIs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    ply
+    prompt-toolkit
+    pygments
+  ];
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    writableTmpDirAsHomeHook
+    gitMinimal
+    glibcLocales
+    pip
+    pyte
+    pytest-mock
+    pytest-subprocess
+    pytestCheckHook
+    requests
+  ];
+
+  disabledTests = [
+    # fails on sandbox
+    "test_bsd_man_page_completions"
+    "test_colorize_file"
+    "test_loading_correctly"
+    "test_no_command_path_completion"
+    "test_xonsh_activator"
+
+    # fails on non-interactive shells
+    "test_bash_and_is_alias_is_only_functional_alias"
+    "test_capture_always"
+    "test_casting"
+    "test_command_pipeline_capture"
+    "test_dirty_working_directory"
+    "test_man_completion"
+    "test_vc_get_branch"
+
+    # flaky tests
+    "test_alias_stability"
+    "test_alias_stability_exception"
+    "test_complete_import"
+    "test_script"
+    "test_subproc_output_format"
+
+    # broken tests
+    "test_repath_backslash"
+
+    # https://github.com/xonsh/xonsh/issues/5569
+    "test_spec_decorator_alias_output_format"
+  ];
+
+  disabledTestPaths = [
+    # fails on sandbox
+    "tests/completers/test_command_completers.py"
+    "tests/shell/test_ptk_highlight.py"
+
+    # fails on non-interactive shells
+    "tests/prompt/test_gitstatus.py"
+    "tests/completers/test_bash_completer.py"
+  ];
+
+  # https://github.com/NixOS/nixpkgs/issues/248978
+  dontWrapPythonPrograms = true;
+
+  env.LC_ALL = "en_US.UTF-8";
+
+  postPatch = ''
+    sed -i -e 's|/bin/ls|${lib.getExe' coreutils "ls"}|' tests/test_execer.py
+    sed -i -e 's|SHELL=xonsh|SHELL=$out/bin/xonsh|' tests/test_integrations.py
+
+    for script in tests/test_integrations.py scripts/xon.sh $(find -name "*.xsh"); do
+      sed -i -e 's|/usr/bin/env|${lib.getExe' coreutils "env"}|' $script
+    done
+    patchShebangs .
+  '';
+
+  passthru = {
+    inherit python;
+    shellPath = "/bin/xonsh";
+    wrapper = throw "The top-level xonsh package is now wrapped. Use it directly.";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://xon.sh/";
+    description = "Python-ish, BASHwards-compatible shell";
+    changelog = "https://github.com/xonsh/xonsh/raw/main/CHANGELOG.rst";
+    license = with lib.licenses; [ bsd3 ];
+    mainProgram = "xonsh";
+    maintainers = with lib.maintainers; [ samlukeyes123 ];
   };
-in
-pythonPackages.buildPythonPackage argset
+}
