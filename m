From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add lean-lsp-mcp package
Date: Fri, 04 Jul 2025 08:40:44 +0000
Message-ID: <422340.patch.1139e7434d7a@nixpkgs.nixlore.dev>
In-Reply-To: <422340@nixpkgs.nixlore.dev>
References: <422340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422340/commits/1139e7434d7a6c473c064df2a004584f89c7e073
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add Lean LSP MCP server package for Model Context Protocol integration
- Provides AI assistants access to Lean theorem prover functionality
- Includes leanclient dependency for Lean server communication
- Simplified package definition with proper dependency management

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/le/lean-lsp-mcp/package.nix | 73 ++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/le/lean-lsp-mcp/package.nix

diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
new file mode 100644
index 000000000000..55be0f6b2cd3
--- /dev/null
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+let
+  leanclient = python3.pkgs.buildPythonPackage rec {
+    pname = "leanclient";
+    version = "0.1.12";
+    pyproject = true;
+
+    src = python3.pkgs.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-yPALTn0WG9D6fT6jDInRt0y10/iyNIUuPEo42srLcIY=";
+    };
+
+    build-system = with python3.pkgs; [
+      poetry-core
+    ];
+
+    dependencies = with python3.pkgs; [
+      orjson
+      tqdm
+    ];
+
+    doCheck = false;
+
+    meta = {
+      description = "Lean client library for Python";
+      homepage = "https://pypi.org/project/leanclient/";
+      license = lib.licenses.mit;
+    };
+  };
+
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "lean-lsp-mcp";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oOo0oOo";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-hCEbVoxiUBRysDiNvZyx9nZTxbaAQsgsQTiQvhyLosM=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    leanclient
+    mcp
+  ];
+
+  # Tests require a running Lean server
+  doCheck = false;
+
+  meta = {
+    description = "Lean Theorem Prover MCP (Model Context Protocol) server";
+    longDescription = ''
+      A Model Context Protocol (MCP) server that provides access to Lean 4 theorem prover
+      functionality. This allows AI assistants and other tools to interact with Lean projects,
+      query definitions, and get theorem proving assistance.
+    '';
+    homepage = "https://github.com/oOo0oOo/lean-lsp-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "lean-lsp-mcp";
+  };
+}
\ No newline at end of file
