From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna-dashboard: init at 0.18.0
Date: Tue, 17 Jun 2025 09:43:51 +0000
Message-ID: <417487.patch.830188f8b5bc@nixpkgs.nixlore.dev>
In-Reply-To: <417487@nixpkgs.nixlore.dev>
References: <417487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417487/commits/830188f8b5bc4bb965b973add4a77664aea829d5
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../optuna-dashboard/default.nix              | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/optuna-dashboard/default.nix

diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
new file mode 100644
index 000000000000..0d15f7496d3f
--- /dev/null
+++ b/pkgs/development/python-modules/optuna-dashboard/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  alembic,
+  boto3,
+  botorch,
+  bottle,
+  cmaes,
+  colorlog,
+  moto,
+  numpy,
+  optuna,
+  packaging,
+  plotly,
+  pytestCheckHook,
+  setuptools,
+  scikit-learn,
+  scipy,
+  streamlit,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "optuna-dashboard";
+  version = "0.18.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "optuna";
+    repo = "optuna-dashboard";
+    tag = "v${version}";
+    hash = "sha256-0L1QTw9srZsHWDVP4J0WMIvndn5pn51Hs/Xz/tusv0I=";
+  };
+
+  dependencies = [
+    alembic
+    bottle
+    cmaes
+    colorlog
+    numpy
+    optuna
+    packaging
+    scikit-learn
+    scipy
+    tqdm
+  ];
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    boto3
+    botorch
+    moto
+    plotly
+    streamlit
+  ];
+
+  # Disable tests that use playwright (needs network)
+  disabledTestPaths = [
+    "e2e_tests/test_dashboard/test_usecases/test_preferential_optimization.py"
+    "e2e_tests/test_dashboard/test_usecases/test_study_history.py"
+    "e2e_tests/test_dashboard/visual_regression_test.py"
+    "e2e_tests/test_standalone/test_study_list.py"
+  ];
+
+  pythonImportsCheck = [ "optuna_dashboard" ];
+
+  meta = {
+    description = "Real-time Web Dashboard for Optuna";
+    homepage = "https://github.com/optuna/optuna-dashboard";
+    changelog = "https://github.com/optuna/optuna-dashboard/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "optuna-dashboard";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 660922c1f2f8..8602c52069f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10831,6 +10831,8 @@ self: super: with self; {
 
   optuna = callPackage ../development/python-modules/optuna { };
 
+  optuna-dashboard = callPackage ../development/python-modules/optuna-dashboard { };
+
   optype = callPackage ../development/python-modules/optype { };
 
   opuslib = callPackage ../development/python-modules/opuslib { };
