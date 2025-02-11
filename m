From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vscode-extensions.dendron.dendron: init at 0.124.0
Date: Tue, 11 Feb 2025 03:38:13 +0000
Message-ID: <381048.patch.d4115f2b4726@nixpkgs.nixlore.dev>
In-Reply-To: <381048@nixpkgs.nixlore.dev>
References: <381048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381048/commits/d4115f2b4726162d088d7aba57ff6166fa3a23e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04c8fc297e130800b5c93e5b9415b684cea814d7)
---
 .../editors/vscode/extensions/default.nix      |  2 ++
 .../extensions/dendron.dendron/default.nix     | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dendron.dendron/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4760969c8c96..9d59c24d70b4 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1282,6 +1282,8 @@ let
         };
       };
 
+      dendron.dendron = callPackage ./dendron.dendron { };
+
       denoland.vscode-deno = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-deno";
diff --git a/pkgs/applications/editors/vscode/extensions/dendron.dendron/default.nix b/pkgs/applications/editors/vscode/extensions/dendron.dendron/default.nix
new file mode 100644
index 000000000000..026683896a62
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dendron.dendron/default.nix
@@ -0,0 +1,18 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "dendron";
+    publisher = "dendron";
+    version = "0.124.0";
+    hash = "sha256-/hxgmmiMUfBtPt5BcuNvtXs3LzDmPwDuUOyDf2udHws=";
+  };
+  meta = {
+    changelog = "https://github.com/dendronhq/dendron/blob/master/CHANGELOG.md";
+    description = "The personal knowledge management (PKM) tool that grows as you do!";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dendron.dendron";
+    homepage = "https://www.dendron.so/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ivyfanchiang ];
+  };
+}
