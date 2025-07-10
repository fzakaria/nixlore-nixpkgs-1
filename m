From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx-lm: init at 0.26.0
Date: Thu, 10 Jul 2025 22:58:47 +0000
Message-ID: <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
In-Reply-To: <424177@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177/commits/33b8a80465508fb2c3e63fb89449ae883bb4e509
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/python-modules/mlx-lm/default.nix

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/mlx-lm/default.nix         | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/mlx-lm/default.nix

diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
new file mode 100644
index 000000000000..e724bb22ff16
--- /dev/null
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  jinja2,
+  mlx,
+  numpy,
+  protobuf,
+  pyyaml,
+  transformers,
+  sentencepiece,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mlx-lm";
+  version = "0.26.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ml-explore";
+    repo = "mlx-lm";
+    tag = "v${version}";
+    hash = "sha256-J69XIqsjQ4sQqhx+EkjKcVXVlQ4A4PGJvICSiCfoSOA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    jinja2
+    mlx
+    numpy
+    protobuf
+    pyyaml
+    transformers
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    sentencepiece
+  ];
+
+  pythonImportsCheck = [
+    "mlx_lm"
+  ];
+
+  disabledTestPaths = [
+    # Requires network access to huggingface.co
+    "tests/test_datsets.py"
+    "tests/test_generate.py"
+    "tests/test_server.py"
+    "tests/test_tokenizers.py"
+    "tests/test_utils.py::TestUtils::test_convert"
+    "tests/test_utils.py::TestUtils::test_load"
+    "tests/test_utils_load_model.py"
+    "tests/test_prompt_cache.py::TestPromptCache::test_cache_to_quantized"
+    "tests/test_prompt_cache.py::TestPromptCache::test_cache_with_generate"
+    "tests/test_prompt_cache.py::TestPromptCache::test_trim_cache_with_generate"
+    # RuntimeError: [metal_kernel] No GPU back-end.
+    "tests/test_models.py::TestModels::test_bitnet"
+  ];
+
+  meta = {
+    description = "Run LLMs with MLX";
+    homepage = "https://github.com/ml-explore/mlx-lm";
+    license = lib.licenses.mit;
+    platforms = [
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ ferrine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bd972a556b9..d177c4e62cdd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9314,6 +9314,8 @@ self: super: with self; {
 
   mlx = callPackage ../development/python-modules/mlx { };
 
+  mlx-lm = callPackage ../development/python-modules/mlx-lm { };
+
   mlxtend = callPackage ../development/python-modules/mlxtend { };
 
   mmcif-pdbx = callPackage ../development/python-modules/mmcif-pdbx { };
