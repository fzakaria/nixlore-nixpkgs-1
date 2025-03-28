From: "Felix Kimmel" <91203390+TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.nimlang.nimlang: init at 1.6.0
Date: Fri, 28 Mar 2025 08:21:36 +0000
Message-ID: <393928.patch.65b9d3a81b19@nixpkgs.nixlore.dev>
In-Reply-To: <393928@nixpkgs.nixlore.dev>
References: <393928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393928/commits/65b9d3a81b1934a23b1d08ec172383b62cf5fb60
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../extensions/nimlang.nimlang/default.nix      | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6243aa942939..5faa935458dc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3802,6 +3802,8 @@ let
         };
       };
 
+      nimlang.nimlang = callPackage ./nimlang.nimlang { };
+
       njpwerner.autodocstring = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "autodocstring";
diff --git a/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix b/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
new file mode 100644
index 000000000000..8eeedfafb8ac
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/nimlang.nimlang/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "nimlang";
+    publisher = "nimlang";
+    version = "1.6.0";
+    hash = "sha256-tMMD1UfmfG+q+qWUpcxfwVSRGO+rpFF7hhWepuFTrdA=";
+  };
+  meta = {
+    description = "Nim language support for VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=nimlang.nimlang";
+    homepage = "https://github.com/nim-lang/vscode-nim";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.therobot2105 ];
+  };
+}
