From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cebra: init at 0.5.0
Date: Mon, 21 Apr 2025 22:40:12 +0000
Message-ID: <400673.patch.01478bf46872@nixpkgs.nixlore.dev>
In-Reply-To: <400673@nixpkgs.nixlore.dev>
References: <400673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400673/commits/01478bf46872a8746aca7b7cbc91dfdd2605b6ff
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cebra/default.nix          | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/python-modules/cebra/default.nix

diff --git a/pkgs/development/python-modules/cebra/default.nix b/pkgs/development/python-modules/cebra/default.nix
new file mode 100644
index 000000000000..c1d3bdb57ec9
--- /dev/null
+++ b/pkgs/development/python-modules/cebra/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+  joblib,
+  numpy,
+  matplotlib,
+  pythonOlder,
+  requests,
+  setuptools,
+  scipy,
+  scikit-learn,
+  torch,
+  tqdm,
+}:
+let
+  version = "0.5.0";
+
+  # building literate_dataclasses which is a core dependency for the project
+  literate_dataclasses = buildPythonPackage {
+    pname = "literate-dataclasses";
+    version = "0.0.6";
+    src = fetchPypi {
+      pname = "literate_dataclasses";
+      version = "0.0.6";
+      hash = "sha256-usA7MYqhlQTcabfOOxoDwXMEuPKpFWM37IrCwCp4By0=";
+    };
+
+    pyproject = true;
+
+    pythonImportsCheck = [
+      "literate_dataclasses"
+    ];
+
+    buildInputs = [
+      setuptools
+    ];
+  };
+in
+buildPythonPackage {
+  inherit version;
+  pname = "cebra";
+  src = fetchFromGitHub {
+    owner = "AdaptiveMotorControlLab";
+    repo = "CEBRA";
+    tag = "v${version}";
+    hash = "sha256-sZSpRjeQSCV7jmWsZ28nd8KCcai3BVXkrPCwh0qaW4A=";
+  };
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  dependencies = [
+    literate_dataclasses
+    joblib
+    numpy
+    scipy
+    scikit-learn
+    torch
+    tqdm
+    matplotlib
+    requests
+  ];
+
+  buildInputs = [
+    setuptools
+  ];
+
+  doCheck = true;
+  # checking the main imports work
+  pythonImportsCheckHook = [
+    "cebra"
+    "cebra.CEBRA"
+    "literate_dataclasses"
+  ];
+
+  #copying the needed outputs of literate_dataclasses into cebra's derivation
+  postInstall = ''
+    mkdir -p $out/lib/python3.12/site-packages/literate_dataclasses
+    cp -r ${literate_dataclasses}/lib/python3.12/site-packages/* $out/lib/python3.12/site-packages/literate_dataclasses/
+  '';
+
+  meta = {
+    changelog = "https://github.com/AdaptiveMotorControlLab/CEBRA/releases/tag/v${version}";
+    description = "Learnable latent embeddings for joint behavioral and neural analysis";
+    homepage = "https://cebra.ai/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.FKouhai ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebcbb4eefda6..dae0ca27bc9d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2284,6 +2284,8 @@ self: super: with self; {
 
   cdcs = callPackage ../development/python-modules/cdcs { };
 
+  cebra = callPackage ../development/python-modules/cebra { };
+
   celery = callPackage ../development/python-modules/celery { };
 
   celery-batches = callPackage ../development/python-modules/celery-batches { };
