From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.pylyzer.pylyzer: init at 0.1.8
Date: Fri, 04 Oct 2024 08:07:10 +0000
Message-ID: <346370.patch.82ce4b5c3dc7@nixpkgs.nixlore.dev>
In-Reply-To: <346370@nixpkgs.nixlore.dev>
References: <346370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346370/commits/82ce4b5c3dc78d83796c87fd4421c0f28936fbba
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix      |  2 ++
 .../extensions/pylyzer.pylyzer/default.nix     | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/pylyzer.pylyzer/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index acdaa0e96bdc..c697b132534f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3903,6 +3903,8 @@ let
         };
       };
 
+      pylyzer.pylyzer = callPackage ./pylyzer.pylyzer { };
+
       pythagoratechnologies.gpt-pilot-vs-code = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "gpt-pilot-vs-code";
diff --git a/pkgs/applications/editors/vscode/extensions/pylyzer.pylyzer/default.nix b/pkgs/applications/editors/vscode/extensions/pylyzer.pylyzer/default.nix
new file mode 100644
index 000000000000..c060c2c2982f
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/pylyzer.pylyzer/default.nix
@@ -0,0 +1,18 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "pylyzer";
+    publisher = "pylyzer";
+    version = "0.1.8";
+    hash = "sha256-GoY4cobxL64bREtgl7q/iR66axSM3tBrle/b9h3ED8Q=";
+  };
+
+  meta = {
+    description = "A VS Code extension for Pylyzer, a fast static code analyzer & language server for Python";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=pylyzer.pylyzer";
+    homepage = "https://github.com/mtshiba/pylyzer/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
