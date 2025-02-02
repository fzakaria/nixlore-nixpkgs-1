From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.compressed-tensors: init at 0.9.1
Date: Sun, 02 Feb 2025 10:59:02 +0000
Message-ID: <378782.patch.9abe16fad92d@nixpkgs.nixlore.dev>
In-Reply-To: <378782@nixpkgs.nixlore.dev>
References: <378782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378782/commits/9abe16fad92dfe378a511a10d638a4c667948325
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compressed-tensors/default.nix            | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/compressed-tensors/default.nix

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
new file mode 100644
index 000000000000..450b87278c0c
--- /dev/null
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pydantic,
+  torch,
+  transformers,
+  nbconvert,
+  nbformat,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "compressed-tensors";
+  version = "0.9.1";
+  pyproject = true;
+
+  # Release on PyPI is missing the `utils` directory, which `setup.py` wants to import
+  src = fetchFromGitHub {
+    owner = "neuralmagic";
+    repo = pname;
+    tag = version;
+    hash = "sha256-AsbNFBvHxjiLl0T4JnQ5QrZdERUUYgS4iJvMRQytzN4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydantic
+    torch
+    transformers
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "compressed_tensors" ];
+
+  nativeCheckInputs = [
+    nbconvert
+    nbformat
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # these try to download models from HF Hub
+    "test_get_observer_token_count"
+    "test_kv_cache_quantization"
+    "test_target_prioritization"
+    "test_load_compressed_sharded"
+    "test_save_compressed_model"
+    "test_apply_tinyllama_dynamic_activations"
+  ];
+
+  disabledTestPaths = [
+    # these try to download models from HF Hub
+    "tests/test_quantization/lifecycle/test_apply.py"
+  ];
+
+  meta = with lib; {
+    description = "A safetensors extension to efficiently store sparse quantized tensors on disk";
+    homepage = "https://github.com/neuralmagic/compressed-tensors";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c3dce22e736..6aef54ccfe51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2586,6 +2586,8 @@ self: super: with self; {
 
   compressed-rtf = callPackage ../development/python-modules/compressed-rtf { };
 
+  compressed-tensors = callPackage ../development/python-modules/compressed-tensors { };
+
   concurrent-log-handler = callPackage ../development/python-modules/concurrent-log-handler { };
 
   conda = callPackage ../development/python-modules/conda { };
