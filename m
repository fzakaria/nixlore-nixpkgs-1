From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mlx-vlm: init at 0.3.3
Date: Fri, 23 May 2025 11:21:45 +0000
Message-ID: <410121.patch.683431a751da@nixpkgs.nixlore.dev>
In-Reply-To: <410121@nixpkgs.nixlore.dev>
References: <410121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410121/commits/683431a751da860d7d9a5689139c639aab16dc00
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlx-vlm/default.nix        | 99 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/mlx-vlm/default.nix

diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
new file mode 100644
index 000000000000..bcbebf882df4
--- /dev/null
+++ b/pkgs/development/python-modules/mlx-vlm/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  datasets,
+  fastapi,
+  mlx,
+  mlx-lm,
+  numpy,
+  opencv-python,
+  pillow,
+  requests,
+  scipy,
+  soundfile,
+  tqdm,
+  transformers,
+  uvicorn,
+
+  # tests
+  psutil,
+  pytestCheckHook,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "mlx-vlm";
+  version = "0.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Blaizzy";
+    repo = "mlx-vlm";
+    tag = "v${version}";
+    hash = "sha256-KhppKqIJPmtjgSXSC3n5HTMm3fDUJaoYJEiGfQ5vGNQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "opencv-python"
+  ];
+  dependencies = [
+    datasets
+    fastapi
+    mlx
+    mlx-lm
+    numpy
+    opencv-python
+    pillow
+    requests
+    scipy
+    soundfile
+    tqdm
+    transformers
+    uvicorn
+  ];
+
+  pythonImportsCheck = [ "mlx_vlm" ];
+
+  nativeCheckInputs = [
+    psutil
+    pytestCheckHook
+    rich
+  ];
+
+  disabledTests = [
+    # Fatal Python error: Aborted
+    # mlx_vlm/models/multi_modality/vision.py", line 174 in __call__
+    "test_multi_modality"
+
+    # RuntimeError: [metal_kernel] No GPU back-end
+    "test_glm4v_moe"
+    "test_kimi_vl"
+  ];
+
+  disabledTestPaths = [
+    # ImportError: cannot import name 'get_class_predicate' from 'mlx_vlm.utils'
+    # This function is indeed not exposed by `mlx_vlm.utils`
+    "mlx_vlm/tests/test_utils.py"
+
+    # fixture 'model_path' not found
+    "mlx_vlm/tests/test_smoke.py"
+  ];
+
+  meta = {
+    description = "Inference and fine-tuning of Vision Language Models (VLMs) on your Mac using MLX";
+    homepage = "https://github.com/Blaizzy/mlx-vlm";
+    changelog = "https://github.com/Blaizzy/mlx-vlm/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6c1c9dc3839..6234b5a07339 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9504,6 +9504,8 @@ self: super: with self; {
 
   mlx-lm = callPackage ../development/python-modules/mlx-lm { };
 
+  mlx-vlm = callPackage ../development/python-modules/mlx-vlm { };
+
   mlxtend = callPackage ../development/python-modules/mlxtend { };
 
   mmcif-pdbx = callPackage ../development/python-modules/mmcif-pdbx { };
