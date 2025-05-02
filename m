From: "ch4og" <mitanick@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.yy0931.vscode-sqlite3-editor: init at 1.0.207
Date: Fri, 02 May 2025 13:42:03 +0000
Message-ID: <403634.patch.33d0a2a6e38c@nixpkgs.nixlore.dev>
In-Reply-To: <403634@nixpkgs.nixlore.dev>
References: <403634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403634/commits/33d0a2a6e38c4800c24a87d812318cc6af32bffd
X-GitHub-Login: ch4og
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../yy0931.vscode-sqlite3-editor/default.nix  | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c9af8689d866..90531ba32cb2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5593,6 +5593,8 @@ let
         };
       };
 
+      yy0931.vscode-sqlite3-editor = callPackage ./yy0931.vscode-sqlite3-editor { };
+
       yzane.markdown-pdf = callPackage ./yzane.markdown-pdf { };
 
       yzhang.dictionary-completion = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix b/pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix
new file mode 100644
index 000000000000..bb3d0be663ad
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/yy0931.vscode-sqlite3-editor/default.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-sqlite3-editor";
+    publisher = "yy0931";
+    version = "1.0.207";
+    hash = "sha256-HToO43MnqJlWcKx4O5C0b7RXyeKY5PzxMY5/3cNOtgE=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/yy0931.vscode-sqlite3-editor/changelog";
+    description = "SQLite3 Editor for VSCode";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=yy0931.vscode-sqlite3-editor";
+    homepage = "https://github.com/yy0931/sqlite3-editor";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.ch4og ];
+  };
+}
