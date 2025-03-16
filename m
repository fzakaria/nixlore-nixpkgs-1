From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.smolagents: init at 1.11.0
Date: Sun, 16 Mar 2025 12:15:51 +0000
Message-ID: <390370.patch.f36480e5b028@nixpkgs.nixlore.dev>
In-Reply-To: <390370@nixpkgs.nixlore.dev>
References: <390370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390370/commits/f36480e5b02840c2e10cfafc922cbf61a515b7de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Barebones library for agents

https://github.com/huggingface/smolagents
---
 .../python-modules/smolagents/default.nix     | 130 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/development/python-modules/smolagents/default.nix

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
new file mode 100644
index 000000000000..678f2e9fb46a
--- /dev/null
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  accelerate,
+  buildPythonPackage,
+  docker,
+  duckduckgo-search,
+  fetchFromGitHub,
+  gradio,
+  huggingface-hub,
+  jinja2,
+  ipython,
+  litellm,
+  markdownify,
+  mcp,
+  openai,
+  pandas,
+  pillow,
+  pytestCheckHook,
+  python-dotenv,
+  rank-bm25,
+  requests,
+  rich,
+  setuptools,
+  soundfile,
+  torch,
+  torchvision,
+  transformers,
+  websocket-client,
+}:
+
+buildPythonPackage rec {
+  pname = "smolagents";
+  version = "1.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "smolagents";
+    tag = "v${version}";
+    hash = "sha256-6+fI5Zp2UyDgcCUXYT34zumDBqkIeW+TXnRNA+SFoxI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    duckduckgo-search
+    huggingface-hub
+    jinja2
+    markdownify
+    pandas
+    pillow
+    python-dotenv
+    requests
+    rich
+  ];
+
+  optional-dependencies = {
+    audio = [ soundfile ];
+    docker = [
+      docker
+      websocket-client
+    ];
+    # e2b = [
+    #   e2b-code-interpreter
+    #   python-dotenv
+    # ];
+    gradio = [ gradio ];
+    litellm = [ litellm ];
+    mcp = [
+      mcp
+      # mcpadapt
+    ];
+    # mlx-lm = [ mlx-lm ];
+    openai = [ openai ];
+    # telemetry = [
+    #   arize-phoenix
+    #   openinference-instrumentation-smolagents
+    #   opentelemetry-exporter-otlp
+    #   opentelemetry-sdk
+    # ];
+    torch = [
+      torch
+      torchvision
+    ];
+    transformers = [
+      accelerate
+      transformers
+    ];
+    # vision = [
+    #   helium
+    #   selenium
+    # ];
+    # vllm = [
+    #   torch
+    #   vllm
+    # ];
+  };
+
+  nativeCheckInputs = [
+    ipython
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "smolagents" ];
+
+  disabledTests = [
+    # Missing dependencies
+    "test_ddgs_with_kwargs"
+    "test_e2b_executor_instantiation"
+    "test_flatten_messages_as_text_for_all_models"
+    "test_from_mcp"
+    "test_import_smolagents_without_extras"
+    "test_vision_web_browser_main"
+    # Tests require network access
+    "test_agent_type_output"
+    "test_can_import_sklearn_if_explicitly_authorized"
+    "test_transformers_message_no_tool"
+    "test_transformers_message_vl_no_tool"
+    "test_transformers_toolcalling_agent"
+    "test_visit_webpage"
+  ];
+
+  meta = {
+    description = "Barebones library for agents";
+    homepage = "https://github.com/huggingface/smolagents";
+    changelog = "https://github.com/huggingface/smolagents/releases/tag/v${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22227021a161..bc7b2f53bc66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15393,6 +15393,8 @@ self: super: with self; {
 
   smoke-zephyr = callPackage ../development/python-modules/smoke-zephyr { };
 
+  smolagents = callPackage ../development/python-modules/smolagents { };
+
   smpplib = callPackage ../development/python-modules/smpplib { };
 
   smpp-pdu = callPackage ../development/python-modules/smpp-pdu { };
