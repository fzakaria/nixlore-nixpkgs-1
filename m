From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.lm-eval: init at 0.4.7
Date: Sun, 19 Jan 2025 18:16:24 +0000
Message-ID: <375125.patch.ea18f998d652@nixpkgs.nixlore.dev>
In-Reply-To: <375125@nixpkgs.nixlore.dev>
References: <375125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375125/commits/ea18f998d652558f00dc74af368a2a4057b169b5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../python-modules/lm-eval/default.nix        | 156 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 158 insertions(+)
 create mode 100644 pkgs/development/python-modules/lm-eval/default.nix

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
new file mode 100644
index 000000000000..87e71e4d3fc8
--- /dev/null
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  accelerate,
+  aiohttp,
+  antlr4-python3-runtime,
+  causal-conv1d,
+  datasets,
+  dill,
+  evaluate,
+  hf-transfer,
+  immutabledict,
+  jsonlines,
+  langdetect,
+  mamba-ssm,
+  more-itertools,
+  nltk,
+  numexpr,
+  numpy,
+  optimum,
+  pandas,
+  peft,
+  pybind11,
+  pytablewriter,
+  pytestCheckHook,
+  requests,
+  rouge-score,
+  sacrebleu,
+  scikit-learn,
+  sentencepiece,
+  sqlitedict,
+  sympy,
+  tenacity,
+  tiktoken,
+  torch,
+  tqdm,
+  tqdm-multiprocess,
+  transformers,
+  vllm,
+  wandb,
+  word2number,
+  zstandard,
+}:
+
+buildPythonPackage rec {
+  pname = "lm-eval";
+  version = "0.4.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "EleutherAI";
+    repo = "lm-evaluation-harness";
+    tag = "v${version}";
+    hash = "sha256-UEY0KrsgWoyj0fnKBca2yYjVTBFje6DdLfvnNFVYFHU=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    accelerate
+    datasets
+    dill
+    evaluate
+    jsonlines
+    more-itertools
+    numexpr
+    peft
+    pybind11
+    pytablewriter
+    rouge-score
+    sacrebleu
+    scikit-learn
+    sqlitedict
+    torch
+    tqdm-multiprocess
+    transformers
+    word2number
+    zstandard
+  ];
+
+  optional-dependencies = {
+    api = [
+      requests
+      aiohttp
+      tenacity
+      tqdm
+      tiktoken
+    ];
+    hf_transfer = [ hf-transfer ];
+    ifeval = [
+      langdetect
+      immutabledict
+      nltk
+    ];
+    neuronx = [ optimum ] ++ optimum.optional-dependencies.neuronx;
+    mamba = [
+      mamba-ssm
+      causal-conv1d
+    ];
+    math = [
+      sympy
+      antlr4-python3-runtime
+    ];
+    optimum = [ optimum ] ++ optimum.optional-dependencies.openvino;
+    sentencepiece = [ sentencepiece ];
+    vllm = [ vllm ];
+    wandb = [
+      wandb
+      pandas
+      numpy
+    ];
+    # Still missing dependencies for the following:
+    # deepsparse, gptq, ibm_watsonx_ai, multilingual, promptsource, sparseml,
+    # zeno, gptqmodel, japanese_leaderboard; all = [...];
+  };
+
+  pythonImportsCheck = [ "lm_eval" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ] ++ optional-dependencies.api;
+
+  preCheck = ''
+    export HOME=$TMP
+  '';
+
+  disabledTests = [
+    "test_deepsparse" # deepsparse is not available
+    "test_model_tokenized_call_usage" # downloads a model
+  ];
+
+  disabledTestPaths = [
+    # attempts to download models
+    "tests/models/test_huggingface.py"
+    "tests/test_evaluator.py"
+    "tests/test_include_path.py"
+    "tests/test_prompt.py"
+    "tests/test_task_manager.py"
+    "tests/test_tasks.py"
+
+    # optimum-intel is not available
+    "tests/models/test_openvino.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/EleutherAI/lm-evaluation-harness/releases/tag/v${version}";
+    description = "A framework for few-shot evaluation of language models";
+    homepage = "https://github.com/EleutherAI/lm-evaluation-harness";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f56f2c03415..24442b19cd57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7643,6 +7643,8 @@ self: super: with self; {
     llvm = pkgs.llvm_14;
   };
 
+  lm-eval = callPackage ../development/python-modules/lm-eval { };
+
   lm-format-enforcer = callPackage ../development/python-modules/lm-format-enforcer { };
 
   lmdb = callPackage ../development/python-modules/lmdb {
