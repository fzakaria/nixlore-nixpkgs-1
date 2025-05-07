From: "Richard Annand" <richard+git@ohheyrj.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.budparr.language-hugo-vscode: init at 1.3.1
Date: Wed, 07 May 2025 23:12:51 +0000
Message-ID: <405090.patch.c3355dc2cf5d@nixpkgs.nixlore.dev>
In-Reply-To: <405090@nixpkgs.nixlore.dev>
References: <405090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405090/commits/c3355dc2cf5d774751ca9e14cc695bea88eb2efd
X-GitHub-Login: ohheyrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../budparr.language-hugo-vscode/default.nix  | 20 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/budparr.language-hugo-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/budparr.language-hugo-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/budparr.language-hugo-vscode/default.nix
new file mode 100644
index 000000000000..b1fb184bc7d5
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/budparr.language-hugo-vscode/default.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "language-hugo-vscode";
+    publisher = "budparr";
+    version = "1.3.1";
+    hash = "sha256-9dp8/gLAb8OJnmsLVbOAKAYZ5whavPW2Ak+WhLqEbJk=";
+  };
+
+  meta = {
+    description = "Adds syntax highlighting and snippets to Hugo files in VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=budparr.language-hugo-vscode";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ohheyrj ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c9af8689d866..a0f50940e3c5 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -825,6 +825,8 @@ let
         };
       };
 
+      budparr.language-hugo-vscode = callPackage ./budparr.language-hugo-vscode { };
+
       bungcip.better-toml = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "better-toml";
