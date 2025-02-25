From: "Parrot7483" <parrot7483@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.fstarlang.fstar-vscode-assistant: init at 0.17.1
Date: Tue, 25 Feb 2025 16:20:08 +0000
Message-ID: <385058.patch.56911820a7d4@nixpkgs.nixlore.dev>
In-Reply-To: <385058@nixpkgs.nixlore.dev>
References: <385058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385058/commits/56911820a7d468957eb43e62a04b3d187d267c27
X-GitHub-Login: parrot7483
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../default.nix                                 | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/fstarlang.fstar-vscode-assistant/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8fbb7a79ad01..25c7c083a85d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1997,6 +1997,8 @@ let
         };
       };
 
+      fstarlang.fstar-vscode-assistant = callPackage ./fstarlang.fstar-vscode-assistant { };
+
       funkyremi.vscode-google-translate = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "funkyremi";
diff --git a/pkgs/applications/editors/vscode/extensions/fstarlang.fstar-vscode-assistant/default.nix b/pkgs/applications/editors/vscode/extensions/fstarlang.fstar-vscode-assistant/default.nix
new file mode 100644
index 000000000000..2390eef07340
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/fstarlang.fstar-vscode-assistant/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "fstar-vscode-assistant";
+    publisher = "FStarLang";
+    version = "0.17.1";
+    hash = "sha256-8Lbb1XPtcd6JHZnlLRQggbVJfynJaK2DQ/XhHy+3joE=";
+  };
+  meta = {
+    description = "An interactive editing mode VS Code extension for F*";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=FStarLang.fstar-vscode-assistant";
+    homepage = "https://github.com/FStarLang/fstar-vscode-assistant";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.parrot7483 ];
+  };
+}
