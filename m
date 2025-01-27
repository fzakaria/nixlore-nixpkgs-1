From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions.dendron.dendron-markdown-preview-enhanced: init at 0.10.57
Date: Mon, 27 Jan 2025 22:24:29 +0000
Message-ID: <377422.patch.e7a6642862d7@nixpkgs.nixlore.dev>
In-Reply-To: <377422@nixpkgs.nixlore.dev>
References: <377422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377422/commits/e7a6642862d7d6af6542a44bd3cd304d84094a48
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       |  4 ++++
 .../default.nix                                 | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dendron.dendron-markdown-preview-enhanced/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b56310fa9383..841130917e79 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1316,6 +1316,10 @@ let
 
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
