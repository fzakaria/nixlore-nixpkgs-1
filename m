From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buttplug-mcp: init at v0.0.1
Date: Mon, 02 Jun 2025 12:13:58 +0000
Message-ID: <413212.patch.ca0931855182@nixpkgs.nixlore.dev>
In-Reply-To: <413212@nixpkgs.nixlore.dev>
References: <413212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413212/commits/ca09318551820cbf1ce9e4659e070c2bb399f8d7
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buttplug-mcp/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/bu/buttplug-mcp/package.nix

diff --git a/pkgs/by-name/bu/buttplug-mcp/package.nix b/pkgs/by-name/bu/buttplug-mcp/package.nix
new file mode 100644
index 000000000000..2eab6952da0b
--- /dev/null
+++ b/pkgs/by-name/bu/buttplug-mcp/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "buttplug-mcp";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ConAcademy";
+    repo = "buttplug-mcp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-C4ZPTO+Gh6g19BrqHugSCF74aAZ888XRTk1AzNpEBok=";
+  };
+
+  vendorHash = "sha256-EoLv7HpdAyEM83m/DTgu9jMh0Nn+v8b2buIavQFJbnY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Buttplug.io Model Context Protocol (MCP) Server";
+    homepage = "https://github.com/ConAcademy/buttplug-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pilz ];
+    mainProgram = "buttplug-mcp";
+  };
+})
