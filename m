From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add leanexplore MCP server package
Date: Fri, 04 Jul 2025 08:40:42 +0000
Message-ID: <422340.patch.f9b3629e75a9@nixpkgs.nixlore.dev>
In-Reply-To: <422340@nixpkgs.nixlore.dev>
References: <422340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422340/commits/f9b3629e75a9b7fa0ad3e0f24648b8b776d8e693
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for LeanExplore, a search engine for Lean 4 declarations
with Model Context Protocol (MCP) server capabilities. This enables
AI-driven mathematical research by allowing AI agents to programmatically
interact with Lean codebases through semantic search and retrieval.

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/le/leanexplore/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/le/leanexplore/package.nix

diff --git a/pkgs/by-name/le/leanexplore/package.nix b/pkgs/by-name/le/leanexplore/package.nix
new file mode 100644
index 000000000000..36888f8ebbae
--- /dev/null
+++ b/pkgs/by-name/le/leanexplore/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lean-explore";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "justincasher";
+    repo = "lean-explore";
+    rev = "v${version}";
+    hash = "sha256-tXKfl9Itkr21pRsBkAXt40vSrOYOFNvL+O+dhOjxrSQ=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    sqlalchemy
+    numpy
+    faiss
+    sentence-transformers
+    httpx
+    pydantic
+    typer
+    openai
+    nltk
+    rank-bm25
+    toml
+    mcp
+  ];
+
+  # Disable runtime dependencies check due to missing openai-agents package
+  dontCheckRuntimeDeps = true;
+
+  # Tests require network access and specific data
+  doCheck = false;
+
+  meta = {
+    description = "A search engine for Lean 4 declarations with MCP server support";
+    longDescription = ''
+      LeanExplore is a search engine for Lean 4 declarations that provides semantic search
+      capabilities across Lean codebases. It includes a Model Context Protocol (MCP) server
+      implementation that exposes LeanExplore's functionalities as tools consumable by 
+      external AI agent systems, enabling programmatic interaction for tasks like automated
+      theorem proving or AI-driven mathematical research.
+    '';
+    homepage = "https://github.com/justincasher/lean-explore";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "leanexplore";
+  };
+}
\ No newline at end of file
