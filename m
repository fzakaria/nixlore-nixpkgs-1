From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.bierner.color-info: init at 0.7.2
Date: Mon, 23 Jun 2025 12:46:35 +0000
Message-ID: <419247.patch.3f2e885ebafe@nixpkgs.nixlore.dev>
In-Reply-To: <419247@nixpkgs.nixlore.dev>
References: <419247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419247/commits/3f2e885ebafe84b78f0be504c75ef33135601406
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/bierner.color-info/default.nix  | 18 ++++++++++++++++++
 .../editors/vscode/extensions/default.nix      |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/bierner.color-info/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/bierner.color-info/default.nix b/pkgs/applications/editors/vscode/extensions/bierner.color-info/default.nix
new file mode 100644
index 000000000000..03e8628db07a
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/bierner.color-info/default.nix
@@ -0,0 +1,18 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "color-info";
+    publisher = "bierner";
+    version = "0.7.2";
+    hash = "sha256-Bf0thdt4yxH7OsRhIXeqvaxD1tbHTrUc4QJcju7Hv90=";
+  };
+  meta = {
+    description = "VSCode Extension that provides additional information about css colors";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=bierner.color-info";
+    homepage = "https://github.com/mattbierner/vscode-color-info";
+    changelog = "https://marketplace.visualstudio.com/items/bierner.color-info/changelog";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.timon ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2be6842a5a42..2f72536b184d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -580,6 +580,8 @@ let
         };
       };
 
+      bierner.color-info = callPackage ./bierner.color-info { };
+
       bierner.docs-view = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "docs-view";
