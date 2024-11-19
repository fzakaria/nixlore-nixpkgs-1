From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.qiskit-ibmq-provider: drop
Date: Tue, 19 Nov 2024 09:24:21 +0000
Message-ID: <357208.patch.0e2bf29c7353@nixpkgs.nixlore.dev>
In-Reply-To: <357208@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208/commits/0e2bf29c73538eedce2b3036855a4184fbde203e
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has been deprecated upstream.
---
 .../qiskit-ibmq-provider/default.nix          | 109 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 1 insertion(+), 111 deletions(-)
 delete mode 100644 pkgs/development/python-modules/qiskit-ibmq-provider/default.nix

diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
deleted file mode 100644
index 6f2d5881f5ed..000000000000
--- a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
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
-  ]
-  ++ lib.optionals withVisualization visualizationPackages;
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
-  ]
-  ++ lib.optionals (!withVisualization) visualizationPackages;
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
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c2aa89c0badf..351153396ba7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -396,6 +396,7 @@ mapAliases {
   PyVirtualDisplay = throw "'PyVirtualDisplay' has been renamed to/replaced by 'pyvirtualdisplay'"; # Converted to throw 2025-10-29
   pyvoro = throw "pyvoro has been removed because it is unmaintained upstream and has been marked as broken since 2023."; # Added 2025-10-11
   qds_sdk = throw "'qds_sdk' has been renamed to/replaced by 'qds-sdk'"; # Converted to throw 2025-10-29
+  qiskit-ibmq-provider = throw "qiskit-imbq-provider has been removed, since it was deprecated upstream"; # added 2025-09-13
   qiskit-ignis = throw "qiskit-ignis has been removed, since it was deprecated upstream"; # added 2025-09-13
   Quandl = throw "'Quandl' has been renamed to/replaced by 'quandl'"; # Converted to throw 2025-10-29
   querystring_parser = throw "'querystring_parser' has been renamed to/replaced by 'querystring-parser'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97cdb537eb69..3c45a80f8de1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15803,8 +15803,6 @@ self: super: with self; {
 
   qiskit-finance = callPackage ../development/python-modules/qiskit-finance { };
 
-  qiskit-ibmq-provider = callPackage ../development/python-modules/qiskit-ibmq-provider { };
-
   qiskit-machine-learning = callPackage ../development/python-modules/qiskit-machine-learning { };
 
   qiskit-nature = callPackage ../development/python-modules/qiskit-nature { };
