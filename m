From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitea-mcp: init at 0.2.0
Date: Fri, 13 Jun 2025 20:35:59 +0000
Message-ID: <416542.patch.5af0124fd7c1@nixpkgs.nixlore.dev>
In-Reply-To: <416542@nixpkgs.nixlore.dev>
References: <416542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416542/commits/5af0124fd7c17416f1375b5535200e078631f6ed
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-mcp/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitea-mcp/package.nix

diff --git a/pkgs/by-name/gi/gitea-mcp/package.nix b/pkgs/by-name/gi/gitea-mcp/package.nix
new file mode 100644
index 000000000000..218674ea6894
--- /dev/null
+++ b/pkgs/by-name/gi/gitea-mcp/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+
+buildGoModule rec {
+  pname = "gitea-mcp";
+  version = "0.2.0";
+
+  src = fetchFromGitea {
+    domain = "gitea.com";
+    owner = "gitea";
+    repo = "gitea-mcp";
+    rev = "v${version}";
+    hash = "sha256-ZUnpE25XIYzSwdEilzXnhqGR676iBQcR2yiT3jhJApc=";
+  };
+
+  vendorHash = "sha256-u9jIjrbDUhnaaeBET+pKQTKhaQLUeQvKOXSBfS0vMJM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.Version=${version}"
+  ];
+
+  meta = {
+    description = "Interact with Gitea instances with MCP";
+    homepage = "https://gitea.com/gitea/gitea-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ etwas ];
+    mainProgram = "gitea-mcp";
+  };
+}
