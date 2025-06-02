From: "Hannes" <h@nnes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.detachhead.basedpyright: init at 1.29.2
Date: Mon, 02 Jun 2025 00:37:53 +0000
Message-ID: <413088.patch.3c64e5025bee@nixpkgs.nixlore.dev>
In-Reply-To: <413088@nixpkgs.nixlore.dev>
References: <413088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413088/commits/3c64e5025bee8faf61efe00a8cd69ace2d88dfc9
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../detachhead.basedpyright/default.nix       | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7db5464ac46b..f77c93c5967c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1339,6 +1339,8 @@ let
         };
       };
 
+      detachhead.basedpyright = callPackage ./detachhead.basedpyright { };
+
       devsense.composer-php-vscode = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "composer-php-vscode";
diff --git a/pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix b/pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix
new file mode 100644
index 000000000000..a83bbd839dbc
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+  ...
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "basedpyright";
+    publisher = "detachhead";
+    version = "1.29.2";
+    hash = "sha256-RNX4UG+zHAFOhp8PI6iW3YaX1ODhpwGwjLFe1MkuzZs=";
+  };
+  meta = {
+    changelog = "https://github.com/detachhead/basedpyright/releases";
+    description = "VS Code static type checking for Python (but based)";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=detachhead.basedpyright";
+    homepage = "https://docs.basedpyright.com/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.hasnep ];
+  };
+}
