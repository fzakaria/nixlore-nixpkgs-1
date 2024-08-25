From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sparsezoo: init at 1.8.1
Date: Sun, 25 Aug 2024 09:57:53 +0000
Message-ID: <337214.patch.084a74183749@nixpkgs.nixlore.dev>
In-Reply-To: <337214@nixpkgs.nixlore.dev>
References: <337214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337214/commits/084a741837498d0d9f2819fb3a5fe0a3bbce89b1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sparsezoo/default.nix      | 118 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/development/python-modules/sparsezoo/default.nix

diff --git a/pkgs/development/python-modules/sparsezoo/default.nix b/pkgs/development/python-modules/sparsezoo/default.nix
new file mode 100644
index 000000000000..fa28c365cad4
--- /dev/null
+++ b/pkgs/development/python-modules/sparsezoo/default.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  click,
+  geocoder,
+  numpy,
+  onnx,
+  pyyaml,
+  requests,
+  tqdm,
+  pandas,
+  protobuf,
+  py-machineid,
+  pydantic,
+
+  # checks
+  matplotlib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sparsezoo";
+  version = "1.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "neuralmagic";
+    repo = "sparsezoo";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-c4F95eVvj673eFO/rbmv4LY3pGmqo+arbsYqElznwdA=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "onnx" ];
+
+  dependencies = [
+    click
+    geocoder
+    numpy
+    onnx
+    pyyaml
+    requests
+    tqdm
+    pandas
+    protobuf
+    py-machineid
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "sparsezoo" ];
+
+  nativeCheckInputs = [
+    matplotlib
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require network access
+    "test_analysis"
+    "test_custom_default"
+    "test_draw_operation_chart"
+    "test_draw_parameter_chart"
+    "test_draw_parameter_operation_combined_chart"
+    "test_draw_sparsity_by_layer_chart"
+    "test_extract_node_id"
+    "test_fail_default_on_empty"
+    "test_folder_structure"
+    "test_from_model_analysis"
+    "test_generate_outputs"
+    "test_get_layer_and_op_counts"
+    "test_get_node_bias"
+    "test_get_node_bias_name"
+    "test_get_node_four_block_sparsity"
+    "test_get_node_num_four_block_zeros_and_size"
+    "test_get_node_num_zeros_and_size"
+    "test_get_node_sparsity"
+    "test_get_node_weight_and_shape"
+    "test_get_node_weight_name"
+    "test_get_ops_dict"
+    "test_get_zero_point"
+    "test_graphql_api_response"
+    "test_is_four_block_sparse_layer"
+    "test_is_parameterized_prunable_layer"
+    "test_is_quantized_layer"
+    "test_is_sparse_layer"
+    "test_latency_extractor"
+    "test_load_files_from_stub"
+    "test_model_from_stub"
+    "test_model_gz_extraction_from_local_files"
+    "test_model_gz_extraction_from_stub"
+    "test_recipe_getters"
+    "test_search_models"
+    "test_setup_model_from_objects"
+    "test_setup_model_from_paths"
+    "test_validate"
+  ];
+
+  disabledTestPaths = [
+    # Require network access
+    "tests/sparsezoo/analyze/test_model_analysis_creation.py"
+    "tests/sparsezoo/deployment_package/utils/test_utils.py"
+  ];
+
+  meta = {
+    description = "Neural network model repository for highly sparse and sparse-quantized models with matching sparsification recipes";
+    homepage = "https://github.com/neuralmagic/sparsezoo";
+    changelog = "https://github.com/neuralmagic/sparsezoo/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6041dc0d25b2..eac120668263 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14806,6 +14806,8 @@ self: super: with self; {
 
   sparse = callPackage ../development/python-modules/sparse { };
 
+  sparsezoo = callPackage ../development/python-modules/sparsezoo { };
+
   spatial-image = callPackage ../development/python-modules/spatial-image { };
 
   spatialmath-python = callPackage ../development/python-modules/spatialmath-python { };
