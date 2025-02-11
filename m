From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode-extensions.dendron.dendron-paste-image: init at 1.1.1
Date: Tue, 11 Feb 2025 03:38:15 +0000
Message-ID: <381048.patch.9b5387adf19b@nixpkgs.nixlore.dev>
In-Reply-To: <381048@nixpkgs.nixlore.dev>
References: <381048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381048/commits/9b5387adf19b281fa023bc8bb30cd06e69a6303c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dfa0dea9afba84d7fafd2a17cb6f95be987e332)
---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../dendron.dendron-paste-image/default.nix     | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index dbccbc33dc8a..07f032611f47 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1288,6 +1288,8 @@ let
         callPackage ./dendron.dendron-markdown-preview-enhanced
           { };
 
+      dendron.dendron-paste-image = callPackage ./dendron.dendron-paste-image { };
+
       denoland.vscode-deno = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-deno";
diff --git a/pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix b/pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix
new file mode 100644
index 000000000000..74cd1f7df510
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dendron.dendron-paste-image/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils, ... }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "dendron-paste-image";
+    publisher = "dendron";
+    version = "1.1.1";
+    hash = "sha256-SlW8MEWBgf8cJsdSzeegqPiAlEvlnrxuvrJJdhHwq2E=";
+  };
+  meta = {
+    description = "Paste images directly from your clipboard to markdown/asciidoc(or other file)!";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dendron.dendron-paste-image";
+    homepage = "https://github.com/dendronhq/dendron-paste-image";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ivyfanchiang ];
+  };
+}
