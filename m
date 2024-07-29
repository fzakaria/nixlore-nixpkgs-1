From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.ax-platform: rename from ax
Date: Mon, 29 Jul 2024 19:43:37 +0000
Message-ID: <330924.patch.41315b2d9659@nixpkgs.nixlore.dev>
In-Reply-To: <330924@nixpkgs.nixlore.dev>
References: <330924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330924/commits/41315b2d9659be30a13b012e0201497863ea930e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pypi.org/project/ax/ is a different package
---
 .../python-modules/ax-platform/default.nix    | 97 +++++++++++++++++++
 .../development/python-modules/ax/default.nix | 97 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 98 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/development/python-modules/ax-platform/default.nix
 delete mode 100644 pkgs/development/python-modules/ax/default.nix

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
new file mode 100644
index 000000000000..079dcdaf3ebf
--- /dev/null
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  ax-platform,
+  botorch,
+  ipywidgets,
+  jinja2,
+  pandas,
+  plotly,
+  python,
+  setuptools,
+  setuptools-scm,
+  typeguard,
+  wheel,
+  hypothesis,
+  mercurial,
+  pyfakefs,
+  pytestCheckHook,
+  yappi,
+  pyre-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "ax-platform";
+  version = "0.4.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "ax";
+    rev = "refs/tags/${version}";
+    hash = "sha256-dj6Gig8N4oLtcZLwPl4QDHG/FwA2nFBtYxSARnWiJJU=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    botorch
+    ipywidgets
+    jinja2
+    pandas
+    plotly
+    typeguard
+    pyre-extensions
+  ];
+
+  env.ALLOW_BOTORCH_LATEST = "1";
+
+  checkInputs = [
+    hypothesis
+    mercurial
+    pyfakefs
+    pytestCheckHook
+    yappi
+  ];
+  pytestFlagsArray = [
+    "--ignore=ax/benchmark"
+    "--ignore=ax/runners/tests/test_torchx.py"
+    # requires pyre_extensions
+    "--ignore=ax/telemetry/tests"
+    "--ignore=ax/core/tests/test_utils.py"
+    "--ignore=ax/early_stopping/tests/test_strategies.py"
+    # broken with sqlalchemy 2
+    "--ignore=ax/service/tests/test_ax_client.py"
+    "--ignore=ax/service/tests/test_scheduler.py"
+    "--ignore=ax/service/tests/test_with_db_settings_base.py"
+    "--ignore=ax/storage"
+  ];
+  disabledTests = [
+    # exact comparison of floating points
+    "test_optimize_l0_homotopy"
+    # AssertionError: 5 != 2
+    "test_get_standard_plots_moo"
+    # AssertionError: Expected 'warning' to be called once. Called 3 times
+    "test_validate_kwarg_typing"
+    # uses torch.equal
+    "test_convert_observations"
+  ];
+  pythonImportsCheck = [ "ax" ];
+
+  # Many portions of the test suite fail under Python 3.12
+  doCheck = lib.versions.majorMinor python.version != "3.12";
+
+  passthru.tests.check = ax-platform.overridePythonAttrs { doCheck = true; };
+
+  meta = with lib; {
+    description = "Ax is an accessible, general-purpose platform for understanding, managing, deploying, and automating adaptive experiments";
+    homepage = "https://ax.dev/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/development/python-modules/ax/default.nix b/pkgs/development/python-modules/ax/default.nix
deleted file mode 100644
index 7b3cc8f2b1c2..000000000000
--- a/pkgs/development/python-modules/ax/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  ax,
-  botorch,
-  ipywidgets,
-  jinja2,
-  pandas,
-  plotly,
-  python,
-  setuptools,
-  setuptools-scm,
-  typeguard,
-  wheel,
-  hypothesis,
-  mercurial,
-  pyfakefs,
-  pytestCheckHook,
-  yappi,
-  pyre-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "ax";
-  version = "0.4.0";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-dj6Gig8N4oLtcZLwPl4QDHG/FwA2nFBtYxSARnWiJJU=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-    wheel
-  ];
-
-  propagatedBuildInputs = [
-    botorch
-    ipywidgets
-    jinja2
-    pandas
-    plotly
-    typeguard
-    pyre-extensions
-  ];
-
-  env.ALLOW_BOTORCH_LATEST = "1";
-
-  checkInputs = [
-    hypothesis
-    mercurial
-    pyfakefs
-    pytestCheckHook
-    yappi
-  ];
-  pytestFlagsArray = [
-    "--ignore=ax/benchmark"
-    "--ignore=ax/runners/tests/test_torchx.py"
-    # requires pyre_extensions
-    "--ignore=ax/telemetry/tests"
-    "--ignore=ax/core/tests/test_utils.py"
-    "--ignore=ax/early_stopping/tests/test_strategies.py"
-    # broken with sqlalchemy 2
-    "--ignore=ax/service/tests/test_ax_client.py"
-    "--ignore=ax/service/tests/test_scheduler.py"
-    "--ignore=ax/service/tests/test_with_db_settings_base.py"
-    "--ignore=ax/storage"
-  ];
-  disabledTests = [
-    # exact comparison of floating points
-    "test_optimize_l0_homotopy"
-    # AssertionError: 5 != 2
-    "test_get_standard_plots_moo"
-    # AssertionError: Expected 'warning' to be called once. Called 3 times
-    "test_validate_kwarg_typing"
-    # uses torch.equal
-    "test_convert_observations"
-  ];
-  pythonImportsCheck = [ "ax" ];
-
-  # Many portions of the test suite fail under Python 3.12
-  doCheck = lib.versions.majorMinor python.version != "3.12";
-
-  passthru.tests.check = ax.overridePythonAttrs { doCheck = true; };
-
-  meta = with lib; {
-    description = "Ax is an accessible, general-purpose platform for understanding, managing, deploying, and automating adaptive experiments";
-    homepage = "https://ax.dev/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b515694b0b91..db7cac08f5b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1088,7 +1088,7 @@ self: super: with self; {
 
   awswrangler = callPackage ../development/python-modules/awswrangler { };
 
-  ax = callPackage ../development/python-modules/ax { };
+  ax-platform = callPackage ../development/python-modules/ax-platform { };
 
   axis = callPackage ../development/python-modules/axis { };
 
