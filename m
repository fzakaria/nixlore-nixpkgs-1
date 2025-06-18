From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ph-hawkins.arc-plus: init at 1.0.2
Date: Wed, 18 Jun 2025 20:53:08 +0000
Message-ID: <417955.patch.4ce1353faa8a@nixpkgs.nixlore.dev>
In-Reply-To: <417955@nixpkgs.nixlore.dev>
References: <417955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417955/commits/4ce1353faa8ab2070642e14bfcb983fb0b313115
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5c4b01fc8e16e704ddc00b90074dbe9e5cd0b52)
---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../extensions/ph-hawkins.arc-plus/default.nix  | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ph-hawkins.arc-plus/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ed0ce1c1bdb8..50dfdcbfd861 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3851,6 +3851,8 @@ let
 
       oops418.nix-env-picker = callPackage ./oops418.nix-env-picker { };
 
+      ph-hawkins.arc-plus = callPackage ./ph-hawkins.arc-plus { };
+
       phind.phind = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "phind";
diff --git a/pkgs/applications/editors/vscode/extensions/ph-hawkins.arc-plus/default.nix b/pkgs/applications/editors/vscode/extensions/ph-hawkins.arc-plus/default.nix
new file mode 100644
index 000000000000..9534fa301bd7
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ph-hawkins.arc-plus/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "arc-plus";
+    publisher = "ph-hawkins";
+    version = "1.0.2";
+    hash = "sha256-kI8UHo16PbOSLXBG9du4Ceb+aorVGGOH17Vg6ufy/D0=";
+  };
+  meta = {
+    description = "UI theme based on the Arc GTK theme while also retaining some elements of the default VS Code theme";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ph-hawkins.arc-plus";
+    homepage = "https://github.com/phil-harmoniq/arc-plus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aduh95 ];
+  };
+}
