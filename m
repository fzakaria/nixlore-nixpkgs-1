From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-mcp-server: init at 0.1.0
Date: Sat, 05 Apr 2025 21:19:50 +0000
Message-ID: <396428.patch.806ecdbf5878@nixpkgs.nixlore.dev>
In-Reply-To: <396428@nixpkgs.nixlore.dev>
References: <396428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396428/commits/806ecdbf5878836815b654753c5e5622d767e653
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-mcp-server/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-mcp-server/package.nix

diff --git a/pkgs/by-name/gi/github-mcp-server/package.nix b/pkgs/by-name/gi/github-mcp-server/package.nix
new file mode 100644
index 000000000000..45d487615bf9
--- /dev/null
+++ b/pkgs/by-name/gi/github-mcp-server/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "github-mcp-server";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "github-mcp-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LpD4zLAeLFod7sCNvBW8u9Wk0lL75OmlRXZqpQsQMOs=";
+  };
+
+  vendorHash = "sha256-YqjcPP4elzdwEVvYUcFBoPYWlFzeT+q2+pxNzgj1X0Q=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    changelog = "https://github.com/github/github-mcp-server/releases/tag/v${finalAttrs.version}";
+    description = "GitHub's official MCP Server";
+    homepage = "https://github.com/github/github-mcp-server";
+    license = lib.licenses.mit;
+    mainProgram = "github-mcp-server";
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
