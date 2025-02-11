From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vscode-extensions.dendron.adjust-heading-level: init at 0.1.0
Date: Tue, 11 Feb 2025 03:38:17 +0000
Message-ID: <381048.patch.de021515a5eb@nixpkgs.nixlore.dev>
In-Reply-To: <381048@nixpkgs.nixlore.dev>
References: <381048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381048/commits/de021515a5eb9b675c89a3ebf98fd270d018ba7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b27db7b22791ddb089958deb3eff4117614b66b)
---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../dendron.adjust-heading-level/default.nix    | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dendron.adjust-heading-level/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 5b19091d7f17..593d37463b90 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1282,6 +1282,8 @@ let
         };
       };
 
+      dendron.adjust-heading-level = callPackage ./dendron.adjust-heading-level { };
+
       dendron.dendron = callPackage ./dendron.dendron { };
 
       dendron.dendron-markdown-preview-enhanced =
diff --git a/pkgs/applications/editors/vscode/extensions/dendron.adjust-heading-level/default.nix b/pkgs/applications/editors/vscode/extensions/dendron.adjust-heading-level/default.nix
new file mode 100644
index 000000000000..87cbe043f486
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dendron.adjust-heading-level/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "adjust-heading-level";
+    publisher = "dendron";
+    version = "0.1.0";
+    hash = "sha256-u50RJ7ETVFUC43mp94VJsR931b9REBaTyRhZE7muoLw=";
+  };
+  meta = {
+    description = "A VSCode extension to adjust the heading level of the selected text";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dendron.adjust-heading-level";
+    homepage = "https://github.com/kevinslin/adjust-heading-level";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ivyfanchiang ];
+  };
+}
