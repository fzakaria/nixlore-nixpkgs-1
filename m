From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] vscode-extensions.ms-python.black-formatter: move extension in its own directory, bump
Date: Mon, 17 Feb 2025 09:39:50 +0000
Message-ID: <382787.patch.a1ec3f39024c@nixpkgs.nixlore.dev>
In-Reply-To: <382787@nixpkgs.nixlore.dev>
References: <382787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382787/commits/a1ec3f39024cdc450c817107c0fbbb4080634a6f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 20 +--------------
 .../ms-python.black-formatter/default.nix     | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 52bc266f05f2..e14391b857e1 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3424,25 +3424,7 @@ let
 
       ms-pyright.pyright = callPackage ./ms-pyright.pyright { };
 
-      ms-python.black-formatter = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "black-formatter";
-          publisher = "ms-python";
-          version = "2024.2.0";
-          hash = "sha256-qIO+YqTXjwgznzUlnPSts1R2BM6iN8B9vESkelGPgZM=";
-        };
-        meta = {
-          changelog = "https://marketplace.visualstudio.com/items/ms-python.black-formatter/changelog";
-          description = "Formatter extension for Visual Studio Code using black";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.black-formatter";
-          homepage = "https://github.com/microsoft/vscode-black-formatter";
-          license = lib.licenses.mit;
-          maintainers = with lib.maintainers; [
-            amadejkastelic
-            sikmir
-          ];
-        };
-      };
+      ms-python.black-formatter = callPackage ./ms-python.black-formatter { };
 
       ms-python.flake8 = callPackage ./ms-python.flake8 { };
 
diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
new file mode 100644
index 000000000000..01fc206f6217
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "ms-python";
+    name = "black-formatter";
+    version = "2024.6.0";
+    hash = "sha256-Waw+WhazNqVoihC/K/tPFH4tCeYYVOFDBfg+AWvs3q4=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/ms-python.black-formatter/changelog";
+    description = "Formatter extension for Visual Studio Code using black";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.black-formatter";
+    homepage = "https://github.com/microsoft/vscode-black-formatter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      amadejkastelic
+      sikmir
+    ];
+  };
+}
