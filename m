From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.hm.riscv-venus: init at 1.9.1
Date: Tue, 29 Apr 2025 09:31:41 +0000
Message-ID: <402782.patch.8146a783df8f@nixpkgs.nixlore.dev>
In-Reply-To: <402782@nixpkgs.nixlore.dev>
References: <402782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402782/commits/8146a783df8f639b3b70668d1f370cf40c53087d
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/hm-riscv/vscode-riscv-venus/releases/tag/v1.9.1
---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c9af8689d866..c94147eb8282 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2417,6 +2417,22 @@ let
         };
       };
 
+      hm.riscv-venus = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "riscv-venus";
+          publisher = "hm";
+          version = "1.9.1";
+          hash = "sha256-cFWPs7ub8gxb2JTVDSfP/odRV4lzvu9VDh5Bnj/8KuE=";
+        };
+        meta = {
+          description = "RISC-V Venus Simulator embedded in VS Code";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=hm.riscv-venus";
+          homepage = "https://github.com/hm-riscv/vscode-riscv-venus";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.qf0xb ];
+        };
+      };
+
       hookyqr.beautify = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "beautify";
