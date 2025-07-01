From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clusterlint: init at 0.12.0
Date: Tue, 01 Jul 2025 10:42:25 +0000
Message-ID: <421462.patch.f7ecabbb6690@nixpkgs.nixlore.dev>
In-Reply-To: <421462@nixpkgs.nixlore.dev>
References: <421462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421462/commits/f7ecabbb6690bd5b0f305ca5154c0082fae66f7b
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <me@aleksana.moe>
---
 pkgs/by-name/cl/clusterlint/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/cl/clusterlint/package.nix

diff --git a/pkgs/by-name/cl/clusterlint/package.nix b/pkgs/by-name/cl/clusterlint/package.nix
new file mode 100644
index 000000000000..b6b294c1e2d1
--- /dev/null
+++ b/pkgs/by-name/cl/clusterlint/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "clusterlint";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "digitalocean";
+    repo = "clusterlint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R6Dm7raIYxpulVtadU5AsSwCd5waOBOJRdD3o2vgGM4=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [ "-X main.Version=${finalAttrs.version}" ];
+
+  # One subpackage fails to build
+  excludedPackages = [ "example-plugin" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Best practices checker for Kubernetes clusters";
+    homepage = "https://github.com/digitalocean/clusterlint";
+    changelog = "https://github.com/digitalocean/clusterlint/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "clusterlint";
+  };
+})
