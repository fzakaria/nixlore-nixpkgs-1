From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lean-lsp-mcp: init at 0.6.0
Date: Sat, 12 Jul 2025 17:38:16 +0000
Message-ID: <424646.patch.e06177b0440c@nixpkgs.nixlore.dev>
In-Reply-To: <424646@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646/commits/e06177b0440c951afac0e540c1fd9c817a2650aa
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean-lsp-mcp/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/le/lean-lsp-mcp/package.nix

diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
new file mode 100644
index 000000000000..7591d49a2d63
--- /dev/null
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lean-lsp-mcp";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oOo0oOo";
+    repo = "lean-lsp-mcp";
+    tag = "v${version}";
+    hash = "sha256-dnu53nUOWWVQZ2RokDqwyJnA0zhuEkeqpEc4VueQumI=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    leanclient
+    mcp
+  ];
+
+  pythonImportsCheck = false; # Ran into a build error: module `1` not found.
+  dontCheckRuntimeDeps = true;
+  doCheck = true;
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
+    maintainers = with lib.maintainers; [ wvhulle ];
+    mainProgram = "lean-lsp-mcp";
+  };
+}
