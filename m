From: "connerohnesorge" <conneroisu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-mcp-server: init at v0.1.0
Date: Wed, 25 Jun 2025 20:52:05 +0000
Message-ID: <420036.patch.888063577c3f@nixpkgs.nixlore.dev>
In-Reply-To: <420036@nixpkgs.nixlore.dev>
References: <420036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420036/commits/888063577c3fe3f8716effeee8c9d07e247b07b8
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terraform-mcp-server/package.nix       | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/te/terraform-mcp-server/package.nix

diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
new file mode 100644
index 000000000000..785ca9579902
--- /dev/null
+++ b/pkgs/by-name/te/terraform-mcp-server/package.nix
@@ -0,0 +1,42 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "terraform-mcp-server";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "terraform-mcp-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HYiA0Mfp87czQShiXbS+y20yQzxTn0+hfM0M1kLFZFM=";
+  };
+
+  vendorHash = "sha256-m4J2WGcL0KB1InyciQEmLOSBw779/kagUOIkTwc4CE4=";
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+  ];
+
+  subPackages = [ "cmd/terraform-mcp-server" ];
+
+  meta = {
+    description = "Terraform Model Context Protocol (MCP) Server";
+    longDescription = ''
+      The Terraform MCP Server is a Go implementation of the Model Context
+      Protocol (MCP) server that provides seamless integration with Terraform
+      Registry APIs, enabling advanced automation and interaction capabilities
+      for developers and tools.
+
+      This server allows LLMs to interact with Terraform modules, providers,
+      and other Terraform Registry features through structured API interactions.
+    '';
+    homepage = "https://github.com/hashicorp/terraform-mcp-server";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ connerohnesorge ];
+    mainProgram = "terraform-mcp-server";
+  };
+})
