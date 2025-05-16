From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vscode-extensions.github.copilot: move in its own directory
Date: Fri, 16 May 2025 08:22:00 +0000
Message-ID: <407552.patch.2b48e069ad11@nixpkgs.nixlore.dev>
In-Reply-To: <407552@nixpkgs.nixlore.dev>
References: <407552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407552/commits/2b48e069ad11a0087423340f3c791c2fd4929961
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 18 +---------------
 .../extensions/github.copilot/default.nix     | 21 +++++++++++++++++++
 2 files changed, 22 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/github.copilot/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7d6f5df0634f..1aba25914f51 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2077,23 +2077,7 @@ let
         };
       };
 
-      github.copilot = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "github";
-          name = "copilot";
-          # Verify which version is available with nix run nixpkgs#vsce -- show github.copilot --json
-          version = "1.317.0";
-          hash = "sha256-w8HH1ibkOrpuKi3Yhzr+DjVIY7HWZ2L4rYzNYrHkfbc=";
-        };
-
-        meta = {
-          description = "GitHub Copilot uses OpenAI Codex to suggest code and entire functions in real-time right from your editor";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=GitHub.copilot";
-          homepage = "https://github.com/features/copilot";
-          license = lib.licenses.unfree;
-          maintainers = [ lib.maintainers.Zimmi48 ];
-        };
-      };
+      github.copilot = callPackage ./github.copilot { };
 
       github.copilot-chat = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/github.copilot/default.nix b/pkgs/applications/editors/vscode/extensions/github.copilot/default.nix
new file mode 100644
index 000000000000..9c295d753fc3
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/github.copilot/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "github";
+    name = "copilot";
+    version = "1.317.0";
+    hash = "sha256-w8HH1ibkOrpuKi3Yhzr+DjVIY7HWZ2L4rYzNYrHkfbc=";
+  };
+
+  meta = {
+    description = "GitHub Copilot uses OpenAI Codex to suggest code and entire functions in real-time right from your editor";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=GitHub.copilot";
+    homepage = "https://github.com/features/copilot";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.Zimmi48 ];
+  };
+}
