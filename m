From: "connerohnesorge" <conneroisu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container-use-mcp-server: init at v0.1.1
Date: Fri, 04 Jul 2025 22:16:08 +0000
Message-ID: <422540.patch.b4cd815d0b4d@nixpkgs.nixlore.dev>
In-Reply-To: <422540@nixpkgs.nixlore.dev>
References: <422540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422540/commits/b4cd815d0b4d24aa0cf91abd19150bb3c73873a9
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/container-use-mcp-server/package.nix   | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/co/container-use-mcp-server/package.nix

diff --git a/pkgs/by-name/co/container-use-mcp-server/package.nix b/pkgs/by-name/co/container-use-mcp-server/package.nix
new file mode 100644
index 000000000000..2879190d72f3
--- /dev/null
+++ b/pkgs/by-name/co/container-use-mcp-server/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "container-use-mcp-server";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "dagger";
+    repo = "container-use";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7AejiFWRzwxDc0DCgDTnmPpXBtZ1AAXrbiY3fCXjJj0=";
+  };
+
+  vendorHash = "sha256-LvLSVP0Qox04bDoxfNtR5qls9B8AWii4icY+Ac1q9N4=";
+
+  subPackages = [ "cmd/cu" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/cu";
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Development environments for coding agents";
+    longDescription = ''
+      Container Use is an MCP (Model Context Protocol) server that provides
+      isolated containerized environments for coding agents. It enables multiple
+      agents to work safely and independently with real-time visibility into
+      agent actions and direct terminal intervention capabilities.
+    '';
+    homepage = "https://github.com/dagger/container-use";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ connerohnesorge ];
+    mainProgram = "cu";
+  };
+})
