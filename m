From: "Bradley Cooley" <bradley.cooley@xiantinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.marus25.cortex-debug: init at 1.6.10
Date: Sat, 08 Feb 2025 18:04:20 +0000
Message-ID: <380416.patch.1fcccc40f272@nixpkgs.nixlore.dev>
In-Reply-To: <380416@nixpkgs.nixlore.dev>
References: <380416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380416/commits/1fcccc40f272fa4f645a0298e40c4f35ac41b90e
X-GitHub-Login: Bradley-Cooley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/Marus/cortex-debug/releases/tag/v1.6.10
---
 .../editors/vscode/extensions/default.nix      |  2 ++
 .../marus25.cortex-debug/default.nix           | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4ca91ebe85bf..a0b59e0362a9 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3126,6 +3126,8 @@ let
         };
       };
 
+      marus25.cortex-debug = callPackage ./marus25.cortex-debug { };
+
       matangover.mypy = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "mypy";
diff --git a/pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix b/pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix
new file mode 100644
index 000000000000..e0fcee449198
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/marus25.cortex-debug/default.nix
@@ -0,0 +1,18 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "cortex-debug";
+    publisher = "marus25";
+    version = "1.6.10";
+    hash = "sha256-6b3JDkX6Xd91VE1h7gYyeukxLsBkn/nNzDQgBm0axRA=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/marus25.cortex-debug/changelog";
+    description = "Visual Studio Code extension for enhancing debug capabilities for Cortex-M Microcontrollers";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=marus25.cortex-debug";
+    homepage = "https://github.com/Marus/cortex-debug";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.bcooley ];
+  };
+}
