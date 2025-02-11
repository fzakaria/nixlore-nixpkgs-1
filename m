From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions.dendron.dendron-markdown-preview-enhanced: init at 0.10.57
Date: Tue, 11 Feb 2025 03:38:14 +0000
Message-ID: <381048.patch.16f8a310b874@nixpkgs.nixlore.dev>
In-Reply-To: <381048@nixpkgs.nixlore.dev>
References: <381048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381048/commits/16f8a310b8741dd975d972fed540b0d60e1abad3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7a6642862d7d6af6542a44bd3cd304d84094a48)
---
 .../editors/vscode/extensions/default.nix       |  4 ++++
 .../default.nix                                 | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dendron.dendron-markdown-preview-enhanced/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9d59c24d70b4..dbccbc33dc8a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1284,6 +1284,10 @@ let
 
       dendron.dendron = callPackage ./dendron.dendron { };
 
+      dendron.dendron-markdown-preview-enhanced =
+        callPackage ./dendron.dendron-markdown-preview-enhanced
+          { };
+
       denoland.vscode-deno = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-deno";
diff --git a/pkgs/applications/editors/vscode/extensions/dendron.dendron-markdown-preview-enhanced/default.nix b/pkgs/applications/editors/vscode/extensions/dendron.dendron-markdown-preview-enhanced/default.nix
new file mode 100644
index 000000000000..11898d16b27f
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dendron.dendron-markdown-preview-enhanced/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "dendron-markdown-preview-enhanced";
+    publisher = "dendron";
+    version = "0.10.57";
+    hash = "sha256-uJmdsC+nKCkAJVH+szNepPcyfHD4ZQ83on195jjqZig=";
+  };
+  meta = {
+    description = "A SUPER POWERFUL markdown extension for Visual Studio Code to bring you a wonderful markdown writing experience";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dendron.dendron-markdown-preview-enhanced";
+    homepage = "https://github.com/dendronhq/markdown-preview-enhanced";
+    license = lib.licenses.ncsa;
+    maintainers = [ lib.maintainers.ivyfanchiang ];
+  };
+}
