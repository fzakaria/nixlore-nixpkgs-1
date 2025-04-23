From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mlcroissant: init at 1.0.17
Date: Wed, 23 Apr 2025 16:27:52 +0000
Message-ID: <401172.patch.cf0af7423763@nixpkgs.nixlore.dev>
In-Reply-To: <401172@nixpkgs.nixlore.dev>
References: <401172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401172/commits/cf0af74237630bbcff00f1f881a6288dea8f21c4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlcroissant/default.nix    | 97 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/python-modules/mlcroissant/default.nix

diff --git a/pkgs/development/python-modules/mlcroissant/default.nix b/pkgs/development/python-modules/mlcroissant/default.nix
new file mode 100644
index 000000000000..7711374c5370
--- /dev/null
+++ b/pkgs/development/python-modules/mlcroissant/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  absl-py,
+  etils,
+  jsonpath-rw,
+  networkx,
+  pandas,
+  pandas-stubs,
+  python-dateutil,
+  rdflib,
+  requests,
+  scipy,
+  tqdm,
+
+  # tests
+  apache-beam,
+  gitpython,
+  pillow,
+  pytestCheckHook,
+  pyyaml,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mlcroissant";
+  version = "1.0.17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mlcommons";
+    repo = "croissant";
+    tag = "v${version}";
+    hash = "sha256-jiyr8x+YRSsRwOVxDPaWemPqglTKVb5jg4rRzUXd3BE=";
+  };
+
+  sourceRoot = "${src.name}/python/mlcroissant";
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    absl-py
+    etils
+    jsonpath-rw
+    networkx
+    pandas
+    pandas-stubs
+    python-dateutil
+    rdflib
+    requests
+    scipy
+    tqdm
+  ] ++ etils.optional-dependencies.epath;
+
+  pythonImportsCheck = [ "mlcroissant" ];
+
+  nativeCheckInputs = [
+    apache-beam
+    gitpython
+    pillow
+    pytestCheckHook
+    pyyaml
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # Requires internet access
+    "test_hermetic_loading_1_1"
+    "test_load_from_huggingface"
+    "test_nonhermetic_loading"
+    "test_nonhermetic_loading_1_0"
+
+    # AssertionError: assert {'records/aud...t32), 22050)'} == {'records/aud...t32), 22050)'}
+    "test_hermetic_loading"
+
+    # AttributeError: 'MaybeReshuffle' object has no attribute 'side_inputs'
+    "test_beam_hermetic_loading"
+  ];
+
+  meta = {
+    description = "High-level format for machine learning datasets that brings together four rich layers";
+    homepage = "https://github.com/mlcommons/croissant";
+    changelog = "https://github.com/mlcommons/croissant/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.all;
+    mainProgram = "mlcroissant";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b158c2b21768..9fa4de0a4e78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8902,6 +8902,8 @@ self: super: with self; {
 
   ml-dtypes = callPackage ../development/python-modules/ml-dtypes { };
 
+  mlcroissant = callPackage ../development/python-modules/mlcroissant { };
+
   mlflow = callPackage ../development/python-modules/mlflow { };
 
   mlrose = callPackage ../development/python-modules/mlrose { };
