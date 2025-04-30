From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dspy: init at 3.0.0b2
Date: Wed, 30 Apr 2025 22:52:12 +0000
Message-ID: <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
In-Reply-To: <403166@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166/commits/e5fb644a7a2c7a93bb523850ac574343b654c1d6
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dspy/default.nix           | 150 ++++++++++++++++++
 .../python-modules/magicattr/default.nix      |   2 +-
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 153 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/dspy/default.nix

diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
new file mode 100644
index 000000000000..5726bb487cbb
--- /dev/null
+++ b/pkgs/development/python-modules/dspy/default.nix
@@ -0,0 +1,150 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  anyio,
+  asyncer,
+  backoff,
+  cachetools,
+  cloudpickle,
+  diskcache,
+  joblib,
+  json-repair,
+  litellm,
+  magicattr,
+  numpy,
+  openai,
+  optuna,
+  pydantic,
+  regex,
+  requests,
+  rich,
+  tenacity,
+  tqdm,
+  ujson,
+  anthropic,
+  build,
+  datamodel-code-generator,
+  pillow,
+  pre-commit,
+  pytest,
+  pytest-asyncio,
+  pytest-mock,
+  ruff,
+  langchain-core,
+  mcp,
+  datasets,
+  pandas,
+  weaviate-client,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "dspy";
+  version = "3.0.0b2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stanfordnlp";
+    repo = "dspy";
+    tag = version;
+    hash = "sha256-iMEppyMf4yLLhoKr7AITs1GoSvZ3msjn3IH/Urws4Ds=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    anyio
+    asyncer
+    backoff
+    cachetools
+    cloudpickle
+    diskcache
+    joblib
+    json-repair
+    litellm
+    magicattr
+    numpy
+    openai
+    optuna
+    pydantic
+    regex
+    requests
+    rich
+    tenacity
+    tqdm
+    ujson
+  ];
+
+  optional-dependencies = {
+    anthropic = [
+      anthropic
+    ];
+    dev = [
+      build
+      datamodel-code-generator
+      litellm
+      pillow
+      pre-commit
+      pytest
+      pytest-asyncio
+      pytest-mock
+      ruff
+    ];
+    langchain = [
+      langchain-core
+    ];
+    mcp = [
+      mcp
+    ];
+    test_extras = [
+      datasets
+      langchain-core
+      mcp
+      optuna
+      pandas
+    ];
+    weaviate = [
+      weaviate-client
+    ];
+  };
+
+  __darwinAllowLocalNetworking = true; # tests run local server
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    datamodel-code-generator
+    litellm
+    pillow
+  ] ++ litellm.optional-dependencies.proxy;
+
+  # Don't try to write to default cache dir (~/.dspy_cache) during import check
+  env.DSPY_CACHEDIR = "$(TMPDIR)/dummy";
+
+  pythonImportsCheck = [
+    "dspy"
+  ];
+
+  disabledTests = [
+    # Require internet access
+    "test_pdf_url_support"
+    "test_different_mime_types"
+    "test_mime_type_from_response_headers"
+    "test_pdf_from_file"
+    "test_image_input_formats"
+    "test_predictor_save_load"
+  ];
+
+  meta = {
+    description = "Framework for programming—not prompting—language models";
+    homepage = "https://github.com/stanfordnlp/dspy";
+    changelog = "https://github.com/stanfordnlp/dspy/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mcwitt ];
+  };
+}
diff --git a/pkgs/development/python-modules/magicattr/default.nix b/pkgs/development/python-modules/magicattr/default.nix
index fa656fae96bb..1e2a0e394c23 100644
--- a/pkgs/development/python-modules/magicattr/default.nix
+++ b/pkgs/development/python-modules/magicattr/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "A getattr and setattr that works on nested objects, lists, dicts, and any combination thereof without resorting to eval";
+    description = "Getattr and setattr that works on nested objects, lists, dicts, and any combination thereof without resorting to eval";
     homepage = "https://github.com/frmdstryr/magicattr";
     changelog = "https://github.com/frmdstryr/magicattr/releases/tag/v${version}";
     license = lib.licenses.mit;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1955a2e8a40d..6c8db2d1a9aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4350,6 +4350,8 @@ self: super: with self; {
 
   dsnap = callPackage ../development/python-modules/dsnap { };
 
+  dspy = callPackage ../development/python-modules/dspy { };
+
   dtfabric = callPackage ../development/python-modules/dtfabric { };
 
   dtlssocket = callPackage ../development/python-modules/dtlssocket { };
