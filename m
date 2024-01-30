From: "Edwin Mackenzie-Owen" <edwin.mowen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jq-lsp: use upstream go flags
Date: Tue, 30 Jan 2024 18:29:20 +0000
Message-ID: <285046.patch.68db973dd84a@nixpkgs.nixlore.dev>
In-Reply-To: <285046@nixpkgs.nixlore.dev>
References: <285046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285046/commits/68db973dd84a6e74d2b25a4eeea1a41b58284597
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/jq-lsp/default.nix         | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/tools/language-servers/jq-lsp/default.nix b/pkgs/development/tools/language-servers/jq-lsp/default.nix
index c3ea2cd3a5ef..13f852790662 100644
--- a/pkgs/development/tools/language-servers/jq-lsp/default.nix
+++ b/pkgs/development/tools/language-servers/jq-lsp/default.nix
@@ -16,6 +16,17 @@ buildGoModule rec {
 
   vendorHash = "sha256-bIe006I1ryvIJ4hC94Ux2YVdlmDIM4oZaK/qXafYYe0=";
 
+  # based on https://github.com/wader/jq-lsp/blob/master/.goreleaser.yml
+  CGO_ENABLED = 0;
+  GOFLAGS = [ "-trimpath" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=${src.rev}"
+    "-X main.builtBy=Nix"
+  ];
+
   meta = with lib; {
     description = "jq language server";
     homepage = "https://github.com/wader/jq-lsp";
