From: "Felix Kimmel" <felix.kimmel@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.huacnlee.autocorrect: init at 2.6.4
Date: Wed, 09 Apr 2025 18:45:09 +0000
Message-ID: <397438.patch.35949250088e@nixpkgs.nixlore.dev>
In-Reply-To: <397438@nixpkgs.nixlore.dev>
References: <397438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397438/commits/35949250088ef24fc4b707136744a1e46bbfd215
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../huacnlee.autocorrect/default.nix          | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/huacnlee.autocorrect/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c69f748211bb..56963fea4a46 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2429,6 +2429,8 @@ let
         };
       };
 
+      huacnlee.autocorrect = callPackage ./huacnlee.autocorrect { };
+
       humao.rest-client = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "humao";
diff --git a/pkgs/applications/editors/vscode/extensions/huacnlee.autocorrect/default.nix b/pkgs/applications/editors/vscode/extensions/huacnlee.autocorrect/default.nix
new file mode 100644
index 000000000000..30f347892bf8
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/huacnlee.autocorrect/default.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "autocorrect";
+    publisher = "huacnlee";
+    version = "2.6.4";
+    hash = "sha256-1cN36FnslttmH66J4Xah1KohM2nEQckNUXHZD+ps2uY=";
+  };
+
+  meta = {
+    description = "AutoCorrect is a linter and formatter to help you to improve copywriting, correct spaces, words, and punctuations between CJK (Chinese, Japanese, Korean).";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=huacnlee.autocorrect";
+    homepage = "https://github.com/huacnlee/autocorrect";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.therobot2105 ];
+  };
+}
