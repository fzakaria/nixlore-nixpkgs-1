From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-mcp-server: init at 0.2.2
Date: Fri, 06 Jun 2025 20:07:31 +0000
Message-ID: <414579.patch.258051955b50@nixpkgs.nixlore.dev>
In-Reply-To: <414579@nixpkgs.nixlore.dev>
References: <414579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414579/commits/258051955b50f0b052ec3d223f6ca0cd4c5e2555
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terraform-mcp-server/package.nix       | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/te/terraform-mcp-server/package.nix

diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
new file mode 100644
index 000000000000..d3a85c31d03f
--- /dev/null
+++ b/pkgs/by-name/te/terraform-mcp-server/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "terraform-mcp-server";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "terraform-mcp-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rc+ojp4h++ctkjS/pew/p06lxWshrkOizkv63BLsmJQ=";
+  };
+
+  doCheck = false;
+
+  vendorHash = "sha256-lW5XIaY5NAn3sSDJExMd1i/dueb4p1Uc4Qpr4xsgmfE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Seamless integration with Terraform ecosystem, enabling advanced automation and interaction capabilities for Infrastructure as Code (IaC) development";
+    homepage = "https://github.com/hashicorp/terraform-mcp-server";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ pilz ];
+    mainProgram = "terraform-mcp-server";
+  };
+})
