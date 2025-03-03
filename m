From: "Maximilian Konter" <maximilian.konter@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.streetsidesoftware.code-spell-checker-german: init at 2.3.2
Date: Mon, 03 Mar 2025 14:30:37 +0000
Message-ID: <386739.patch.27c8a282f9f0@nixpkgs.nixlore.dev>
In-Reply-To: <386739@nixpkgs.nixlore.dev>
References: <386739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386739/commits/27c8a282f9f08c8b495dc3db87789a1474f487ce
X-GitHub-Login: Koschi13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix      |  4 ++++
 .../default.nix                                | 18 ++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 383cef780207..12199008f8d2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4628,6 +4628,10 @@ let
         };
       };
 
+      streetsidesoftware.code-spell-checker-german =
+        callPackage ./streetsidesoftware.code-spell-checker-german
+          { };
+
       styled-components.vscode-styled-components = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-styled-components";
diff --git a/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
new file mode 100644
index 000000000000..260d06879d63
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
@@ -0,0 +1,18 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "code-spell-checker-german";
+    publisher = "streetsidesoftware";
+    version = "2.3.2";
+    hash = "sha256-40Oc6ycNog9cxG4G5gCps2ADrM/wLuKWFrD4lnd91Z4=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/streetsidesoftware.code-spell-checker-german/changelog";
+    description = "German dictionary extension for VS Code.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=streetsidesoftware.code-spell-checker-german";
+    homepage = "https://streetsidesoftware.github.io/vscode-spell-checker-german";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.koschi13 ];
+  };
+}
