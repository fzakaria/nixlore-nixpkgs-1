From: "connerohnesorge" <conneroisu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitea-mcp-server: init at 0.2.0
Date: Thu, 05 Jun 2025 22:28:15 +0000
Message-ID: <414358.patch.a36484e29790@nixpkgs.nixlore.dev>
In-Reply-To: <414358@nixpkgs.nixlore.dev>
References: <414358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414358/commits/a36484e2979026d983a313ed9567ee12f551f854
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A typescript Model Context Protocol (MCP) server that integrates with
Gitea to allow retrieval of repository and organizational data.
---
 pkgs/by-name/gi/gitea-mcp-server/package.nix | 43 ++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitea-mcp-server/package.nix

diff --git a/pkgs/by-name/gi/gitea-mcp-server/package.nix b/pkgs/by-name/gi/gitea-mcp-server/package.nix
new file mode 100644
index 000000000000..4313000fdb78
--- /dev/null
+++ b/pkgs/by-name/gi/gitea-mcp-server/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gitea-mcp-server";
+  version = "0.2.0";
+
+  src = fetchFromGitea {
+    domain = "gitea.com";
+    owner = "gitea";
+    repo = "gitea-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZUnpE25XIYzSwdEilzXnhqGR676iBQcR2yiT3jhJApc=";
+  };
+
+  vendorHash = "sha256-u9jIjrbDUhnaaeBET+pKQTKhaQLUeQvKOXSBfS0vMJM=";
+
+  subPackages = [ "." ];
+
+  doCheck = false; # no test
+
+  postInstall = ''
+    install -Dm644 README.md LICENSE -t $out/share/doc/gitea-mcp-server
+  '';
+
+  meta = {
+    description = "Gitea Model Context Protocol (MCP) Server";
+    longDescription = ''
+      The Gitea MCP Server is a Model Context Protocol (MCP) server that provides
+      seamless integration with Gitea APIs, enabling advanced automation and
+      interaction capabilities for developers and tools.
+
+      This server allows LLMs to interact with Gitea repositories, issues, pull
+      requests, and other Gitea features through structured API interactions.
+    '';
+    homepage = "https://gitea.com/gitea/gitea-mcp";
+    license = lib.licenses.mit;
+    mainProgram = "gitea-mcp";
+    maintainers = with lib.maintainers; [ connerohnesorge ];
+  };
+})
