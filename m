From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fix leanexplore openai-agents dependency
Date: Fri, 04 Jul 2025 08:40:43 +0000
Message-ID: <422340.patch.d6f357046a8e@nixpkgs.nixlore.dev>
In-Reply-To: <422340@nixpkgs.nixlore.dev>
References: <422340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422340/commits/d6f357046a8ed6813f3cc8c9525a53b80a9d4a92
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add openai-agents package (v0.1.0) to support leanexplore agent functionality
- Update leanexplore package to include openai-agents dependency
- This resolves the "ModuleNotFoundError: No module named 'agents'" error

The openai-agents package provides the OpenAI Agents SDK, a lightweight
framework for building multi-agent workflows that supports LLM interactions
and is required for leanexplore's agent chat functionality.

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/le/leanexplore/package.nix   |  2 +
 pkgs/by-name/op/openai-agents/package.nix | 70 +++++++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/op/openai-agents/package.nix

diff --git a/pkgs/by-name/le/leanexplore/package.nix b/pkgs/by-name/le/leanexplore/package.nix
index 36888f8ebbae..ac8a5a9f5f82 100644
--- a/pkgs/by-name/le/leanexplore/package.nix
+++ b/pkgs/by-name/le/leanexplore/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  callPackage,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -34,6 +35,7 @@ python3.pkgs.buildPythonApplication rec {
     rank-bm25
     toml
     mcp
+    (callPackage ../../op/openai-agents/package.nix {})
   ];
 
   # Disable runtime dependencies check due to missing openai-agents package
diff --git a/pkgs/by-name/op/openai-agents/package.nix b/pkgs/by-name/op/openai-agents/package.nix
new file mode 100644
index 000000000000..533d49d356b8
--- /dev/null
+++ b/pkgs/by-name/op/openai-agents/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "openai-agents";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openai";
+    repo = "openai-agents-python";
+    rev = "v${version}";
+    hash = "sha256-2Kn+pG/pxl7ffBr54YFViNMnAkIy49Jy0njdb4PLhRI=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    openai
+    pydantic
+    griffe
+    typing-extensions
+    requests
+    mcp
+    types-requests
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    voice = [
+      numpy
+      websockets
+    ];
+    viz = [
+      graphviz
+    ];
+    litellm = [
+      # litellm package not available in nixpkgs yet
+    ];
+  };
+
+  # Disable runtime dependencies check due to some optional dependencies
+  dontCheckRuntimeDeps = true;
+
+  # Tests require API keys and external services
+  doCheck = false;
+
+  meta = {
+    description = "OpenAI Agents SDK - A lightweight, powerful framework for multi-agent workflows";
+    longDescription = ''
+      The OpenAI Agents SDK is a lightweight yet powerful framework for building
+      multi-agent workflows. It is provider-agnostic, supporting the OpenAI Responses
+      and Chat Completions APIs, as well as 100+ other LLMs.
+
+      Features include:
+      - Agents: LLMs equipped with instructions and tools
+      - Handoffs: Allow agents to delegate to other agents for specific tasks
+      - Guardrails: Enable the inputs to agents to be validated
+      - Function tools: Turn any Python function into a tool
+      - Tracing: Built-in tracing for debugging and monitoring
+    '';
+    homepage = "https://github.com/openai/openai-agents-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
\ No newline at end of file
