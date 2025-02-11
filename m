From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode-extensions.dendron.dendron-snippet-maker: init at 0.1.6
Date: Tue, 11 Feb 2025 03:38:16 +0000
Message-ID: <381048.patch.48b1a5ed8bb7@nixpkgs.nixlore.dev>
In-Reply-To: <381048@nixpkgs.nixlore.dev>
References: <381048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381048/commits/48b1a5ed8bb778a177fe283e035f700c89f27519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6eb1703ea60b5d1b6bb8e47159589905decc5aa)
---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../dendron.dendron-snippet-maker/default.nix   | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dendron.dendron-snippet-maker/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 07f032611f47..5b19091d7f17 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1290,6 +1290,8 @@ let
 
       dendron.dendron-paste-image = callPackage ./dendron.dendron-paste-image { };
 
+      dendron.dendron-snippet-maker = callPackage ./dendron.dendron-snippet-maker { };
+
       denoland.vscode-deno = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-deno";
diff --git a/pkgs/applications/editors/vscode/extensions/dendron.dendron-snippet-maker/default.nix b/pkgs/applications/editors/vscode/extensions/dendron.dendron-snippet-maker/default.nix
new file mode 100644
index 000000000000..2088e4f2a7db
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dendron.dendron-snippet-maker/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "dendron-snippet-maker";
+    publisher = "dendron";
+    version = "0.1.6";
+    hash = "sha256-KOIbAt6EjqRGaqOlCV+HO9phR4tk2KV/+FMCefCKN+8=";
+  };
+  meta = {
+    description = "Easily create markdown snippets. Used in Dendron but can also be used standalone.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dendron.dendron-snippet-maker";
+    homepage = "https://github.com/dendronhq/easy-snippet-maker";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ivyfanchiang ];
+  };
+}
