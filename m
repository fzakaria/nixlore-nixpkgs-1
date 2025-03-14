From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotlsaflare: init at 2.7.2
Date: Fri, 14 Mar 2025 17:59:04 +0000
Message-ID: <389882.patch.6546f7fc5ca6@nixpkgs.nixlore.dev>
In-Reply-To: <389882@nixpkgs.nixlore.dev>
References: <389882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389882/commits/6546f7fc5ca60613a1bf502f603725c114372d6c
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotlsaflare/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/go/gotlsaflare/package.nix

diff --git a/pkgs/by-name/go/gotlsaflare/package.nix b/pkgs/by-name/go/gotlsaflare/package.nix
new file mode 100644
index 000000000000..d331b3933537
--- /dev/null
+++ b/pkgs/by-name/go/gotlsaflare/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gotlsaflare";
+  version = "2.7.2";
+
+  src = fetchFromGitHub {
+    owner = "Stenstromen";
+    repo = "gotlsaflare";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MryKBTFTdjoi8Bn39kCcyCVsj/C/lPJUaEgliLkHXuQ=";
+  };
+
+  vendorHash = "sha256-ZC1OD7TYE0CL8Vsopgeh+K13Rcm0mI9I2BpdDNpDSWE=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gotlsaflare \
+      --bash <($out/bin/gotlsaflare completion bash) \
+      --fish <($out/bin/gotlsaflare completion fish) \
+      --zsh <($out/bin/gotlsaflare completion zsh)
+  '';
+
+  meta = {
+    description = "Update TLSA DANE records on cloudflare from x509 certificates";
+    homepage = "https://github.com/Stenstromen/gotlsaflare";
+    changelog = "https://github.com/Stenstromen/gotlsaflare/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ szlend ];
+    mainProgram = "gotlsaflare";
+  };
+})
