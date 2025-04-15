From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.qiskit-ibmq-provider: drop
Date: Tue, 15 Apr 2025 16:27:23 +0000
Message-ID: <398907.patch.e05c67a9a59f@nixpkgs.nixlore.dev>
In-Reply-To: <398907@nixpkgs.nixlore.dev>
References: <398907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398907/commits/e05c67a9a59f66310616b29ce7bc2222bfce7323
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has been deprecated upstream.
---
 .../qiskit-ibmq-provider/default.nix          | 107 ------------------
 pkgs/top-level/python-packages.nix            |   2 -
 2 files changed, 109 deletions(-)
 delete mode 100644 pkgs/development/python-modules/qiskit-ibmq-provider/default.nix

diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
deleted file mode 100644
index 833dec1f0d2c..000000000000
--- a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  pythonOlder,
-  buildPythonPackage,
-  fetchFromGitHub,
-  arrow,
-  nest-asyncio,
-  qiskit-terra,
-  requests,
-  requests-ntlm,
-  websocket-client,
-  # Visualization inputs
-  withVisualization ? true,
-  ipython,
-  ipyvuetify,
-  ipywidgets,
-  matplotlib,
-  plotly,
-  pyperclip,
-  seaborn,
-  # check inputs
-  pytestCheckHook,
-  nbconvert,
-  nbformat,
-  pproxy,
-  qiskit-aer,
-  websockets,
-  vcrpy,
-}:
-
-let
-  visualizationPackages = [
-    ipython
-    ipyvuetify
-    ipywidgets
-    matplotlib
-    plotly
-    pyperclip
-    seaborn
-  ];
-in
-buildPythonPackage rec {
-  pname = "qiskit-ibmq-provider";
-  version = "0.20.2";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "Qiskit";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-7dIspeJpukLDfICoBPPZZWdzkVumtvh+NRxvtmnvWH0=";
-  };
-
-  propagatedBuildInputs = [
-    arrow
-    nest-asyncio
-    qiskit-terra
-    requests
-    requests-ntlm
-    websocket-client
-    websockets
-  ] ++ lib.optionals withVisualization visualizationPackages;
-
-  postPatch = ''
-    substituteInPlace setup.py --replace "websocket-client>=1.0.1" "websocket-client"
-  '';
-
-  # Most tests require credentials to run on IBMQ
-  nativeCheckInputs = [
-    pytestCheckHook
-    nbconvert
-    nbformat
-    pproxy
-    qiskit-aer
-    vcrpy
-  ] ++ lib.optionals (!withVisualization) visualizationPackages;
-
-  pythonImportsCheck = [ "qiskit.providers.ibmq" ];
-  disabledTests = [
-    "test_coder_operators" # fails for some reason on nixos-21.05+
-    # These disabled tests require internet connection, aren't skipped elsewhere
-    "test_old_api_url"
-    "test_non_auth_url"
-    "test_non_auth_url_with_hub"
-    "test_coder_optimizers" # TODO: reenable when package scikit-quant is packaged, either in NUR or nixpkgs
-
-    # slow tests
-    "test_websocket_retry_failure"
-    "test_invalid_url"
-  ];
-
-  # Skip tests that rely on internet access (mostly to IBM Quantum Experience cloud).
-  # Options defined in qiskit.terra.test.testing_options.py::get_test_options
-  preCheck = ''
-    export QISKIT_TESTS=skip_online
-  '';
-
-  meta = with lib; {
-    description = "Qiskit provider for accessing the quantum devices and simulators at IBMQ";
-    homepage = "https://github.com/Qiskit/qiskit-ibmq-provider";
-    changelog = "https://qiskit.org/documentation/release_notes.html";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ drewrisinger ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cefe0a41ea2e..a9881ae8d9cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14564,8 +14564,6 @@ self: super: with self; {
 
   qiskit-finance = callPackage ../development/python-modules/qiskit-finance { };
 
-  qiskit-ibmq-provider = callPackage ../development/python-modules/qiskit-ibmq-provider { };
-
   qiskit-machine-learning = callPackage ../development/python-modules/qiskit-machine-learning { };
 
   qiskit-nature = callPackage ../development/python-modules/qiskit-nature { };
