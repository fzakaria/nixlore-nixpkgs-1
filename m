From: "Ludovic Ortega" <ludovic.ortega@adminafk.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.ms-azuretools.vscode-containers: init at 2.0.3
Date: Sun, 06 Jul 2025 10:18:29 +0000
Message-ID: <422902.patch.62f9f1417fb1@nixpkgs.nixlore.dev>
In-Reply-To: <422902@nixpkgs.nixlore.dev>
References: <422902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422902/commits/62f9f1417fb1938320e55a443fbe35b6a4e29acd
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovic Ortega <ludovic.ortega@adminafk.fr>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../default.nix                               | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-containers/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e359cd07d460..6e8bc23633bc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3268,6 +3268,8 @@ let
 
       ms-azuretools.vscode-bicep = callPackage ./ms-azuretools.vscode-bicep { };
 
+      ms-azuretools.vscode-containers = callPackage ./ms-azuretools.vscode-containers { };
+
       ms-azuretools.vscode-docker = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "ms-azuretools";
diff --git a/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-containers/default.nix b/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-containers/default.nix
new file mode 100644
index 000000000000..984db33682be
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-containers/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "ms-azuretools";
+    name = "vscode-containers";
+    version = "2.0.3";
+    hash = "sha256-MAeE99XmjIjYbr72UymnkrDKsNRSjNiB1jdffKTosHQ=";
+  };
+
+  meta = {
+    changelog = "https://github.com/microsoft/vscode-containers/releases";
+    description = "Container Tools Extension for Visual Studio Code ";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-containers";
+    homepage = "https://github.com/microsoft/vscode-containers";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.m0nsterrr ];
+  };
+}
