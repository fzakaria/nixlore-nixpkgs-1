From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbqa: move to python3Packages.nbqa
Date: Fri, 20 Sep 2024 22:24:24 +0000
Message-ID: <343376.patch.608acb2cdb0f@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376/commits/608acb2cdb0f06721ad695a2f7abf53161ecdc5b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbqa/package.nix              | 115 -----------------
 .../python-modules/nbqa/default.nix           | 120 ++++++++++++++++++
 .../development/python-modules/nbqa/tests.nix |   5 +
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 128 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/by-name/nb/nbqa/package.nix
 create mode 100644 pkgs/development/python-modules/nbqa/default.nix
 create mode 100644 pkgs/development/python-modules/nbqa/tests.nix

diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
deleted file mode 100644
index f4b1a8fdf527..000000000000
--- a/pkgs/by-name/nb/nbqa/package.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-
-  # optional-dependencies
-  black,
-  blacken-docs,
-  ruff,
-
-  # passthru
-  testers,
-  nbqa,
-}:
-python3.pkgs.buildPythonApplication rec {
-  pname = "nbqa";
-  version = "1.9.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "nbQA-dev";
-    repo = "nbQA";
-    rev = "refs/tags/${version}";
-    hash = "sha256-9s+q2unh+jezU0Er7ZH0tvgntmPFts9OmsgAMeQXRrY=";
-  };
-
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
-
-  passthru.optional-dependencies = {
-    black = [ black ];
-    blacken-docs = [ blacken-docs ];
-    flake8 = [ python3.pkgs.flake8 ];
-    isort = [ python3.pkgs.isort ];
-    jupytext = [ python3.pkgs.jupytext ];
-    mypy = [ python3.pkgs.mypy ];
-    pylint = [ python3.pkgs.pylint ];
-    pyupgrade = [ python3.pkgs.pyupgrade ];
-    ruff = [ ruff ];
-  };
-
-  dependencies =
-    with python3.pkgs;
-    [
-      autopep8
-      ipython
-      tokenize-rt
-      tomli
-    ]
-    ++ builtins.attrValues passthru.optional-dependencies;
-
-  postPatch = ''
-    # Force using the Ruff executable rather than the Python package
-    substituteInPlace nbqa/__main__.py --replace 'if shell:' 'if shell or main_command == "ruff":'
-  '';
-
-  preCheck = ''
-    # Allow the tests to run `nbqa` itself from the path
-    export PATH="$out/bin":"$PATH"
-  '';
-
-  nativeCheckInputs =
-    [
-      black
-      ruff
-    ]
-    ++ (with python3.pkgs; [
-      autoflake
-      distutils
-      flake8
-      isort
-      jupytext
-      mdformat
-      pre-commit-hooks
-      pydocstyle
-      pylint
-      pytestCheckHook
-      pyupgrade
-      yapf
-    ]);
-
-  disabledTests = [
-    # Test data not found
-    "test_black_multiple_files"
-    "test_black_return_code"
-    "test_grep"
-    "test_jupytext_on_folder"
-    "test_mypy_works"
-    "test_running_in_different_dir_works"
-    "test_unable_to_reconstruct_message_pythonpath"
-    "test_with_subcommand"
-    "test_pylint_works"
-  ];
-
-  disabledTestPaths = [
-    # Test data not found
-    "tests/test_include_exclude.py"
-  ];
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = nbqa;
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/nbQA-dev/nbQA";
-    changelog = "https://nbqa.readthedocs.io/en/latest/history.html";
-    description = "Run ruff, isort, pyupgrade, mypy, pylint, flake8, black, blacken-docs, and more on Jupyter Notebooks";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ l0b0 ];
-    mainProgram = "nbqa";
-  };
-}
diff --git a/pkgs/development/python-modules/nbqa/default.nix b/pkgs/development/python-modules/nbqa/default.nix
new file mode 100644
index 000000000000..1d0baee22dbc
--- /dev/null
+++ b/pkgs/development/python-modules/nbqa/default.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  buildPythonPackage,
+  callPackage,
+  fetchFromGitHub,
+  setuptools,
+  autoflake,
+  autopep8,
+  distutils,
+  ipython,
+  mdformat,
+  pre-commit-hooks,
+  pydocstyle,
+  pytestCheckHook,
+  tokenize-rt,
+  tomli,
+  yapf,
+  # Optional Dependencies
+  flake8,
+  isort,
+  jupytext,
+  mypy,
+  pylint,
+  pyupgrade,
+  black,
+  blacken-docs,
+  ruff,
+}:
+
+buildPythonPackage rec {
+  pname = "nbqa";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nbQA-dev";
+    repo = "nbQA";
+    rev = "refs/tags/${version}";
+    hash = "sha256-9s+q2unh+jezU0Er7ZH0tvgntmPFts9OmsgAMeQXRrY=";
+  };
+
+  build-system = [ setuptools ];
+
+  passthru.optional-dependencies = {
+    inherit
+      black
+      blacken-docs
+      flake8
+      isort
+      jupytext
+      mypy
+      pylint
+      pyupgrade
+      ruff
+      ;
+  };
+
+  dependencies = [
+    autopep8
+    ipython
+    tokenize-rt
+    tomli
+  ] ++ builtins.attrValues passthru.optional-dependencies;
+
+  postPatch = ''
+    # Force using the Ruff executable rather than the Python package
+    substituteInPlace nbqa/__main__.py --replace 'if shell:' 'if shell or main_command == "ruff":'
+  '';
+
+  preCheck = ''
+    # Allow the tests to run `nbqa` itself from the path
+    export PATH="$out/bin":"$PATH"
+  '';
+
+  nativeCheckInputs = [
+    black
+    ruff
+    autoflake
+    distutils
+    flake8
+    isort
+    jupytext
+    mdformat
+    pre-commit-hooks
+    pydocstyle
+    pylint
+    pytestCheckHook
+    pyupgrade
+    yapf
+  ];
+
+  disabledTests = [
+    # Test data not found
+    "test_black_multiple_files"
+    "test_black_return_code"
+    "test_grep"
+    "test_jupytext_on_folder"
+    "test_mypy_works"
+    "test_running_in_different_dir_works"
+    "test_unable_to_reconstruct_message_pythonpath"
+    "test_with_subcommand"
+    "test_pylint_works"
+  ];
+
+  disabledTestPaths = [
+    # Test data not found
+    "tests/test_include_exclude.py"
+  ];
+
+  passthru.tests = callPackage ./tests.nix { };
+
+  meta = {
+    homepage = "https://github.com/nbQA-dev/nbQA";
+    changelog = "https://nbqa.readthedocs.io/en/latest/history.html";
+    description = "Run ruff, isort, pyupgrade, mypy, pylint, flake8, black, blacken-docs, and more on Jupyter Notebooks";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ l0b0 ];
+    mainProgram = "nbqa";
+  };
+}
diff --git a/pkgs/development/python-modules/nbqa/tests.nix b/pkgs/development/python-modules/nbqa/tests.nix
new file mode 100644
index 000000000000..1807aa3b760b
--- /dev/null
+++ b/pkgs/development/python-modules/nbqa/tests.nix
@@ -0,0 +1,5 @@
+{ testers, nbqa }:
+
+{
+  version = testers.testVersion { package = nbqa; };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f56074aae5a3..fc228919929c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1054,6 +1054,7 @@ mapAliases ({
 
   ### N ###
 
+  nbqa = lib.warn "nbqa has been moved to python3Packages.nbqa" python3Packages.nbqa; # Added 2024-09-20
   ncdu_2 = ncdu; # Added 2022-07-22
   neocities-cli = neocities; # Added 2024-07-31
   nestopia = throw "nestopia was forked; use nestopia-ue instead"; # Added 2024-01-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74cb990650ae..fa44efae5f14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8737,6 +8737,8 @@ self: super: with self; {
 
   nbmake = callPackage ../development/python-modules/nbmake { };
 
+  nbqa = callPackage ../development/python-modules/nbqa { };
+
   nbsmoke = callPackage ../development/python-modules/nbsmoke { };
 
   nbsphinx = callPackage ../development/python-modules/nbsphinx { };
