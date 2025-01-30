From: "Felix Kimmel" <91203390+TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.platformio.platformio-vscode-ide: init at 3.3.4
Date: Thu, 30 Jan 2025 22:04:54 +0000
Message-ID: <378133.patch.1ca27a5e0032@nixpkgs.nixlore.dev>
In-Reply-To: <378133@nixpkgs.nixlore.dev>
References: <378133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378133/commits/1ca27a5e00329a7c7acb10b57db9afd54c14db55
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 17 +---------------
 .../default.nix                               | 20 +++++++++++++++++++
 2 files changed, 21 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/platformio.platformio-vscode-ide/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f4097a8e7912..88bef80820fe 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4039,22 +4039,7 @@ let
         };
       };
 
-      platformio.platformio-vscode-ide = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "platformio-ide";
-          publisher = "platformio";
-          version = "3.3.4";
-          hash = "sha256-qfNz4IYjCmCMFLtAkbGTW5xnsVT8iDnFWjrgkmr2Slk=";
-        };
-        meta = {
-          changelog = "https://marketplace.visualstudio.com/items/platformio.platformio-ide/changelog";
-          description = "Open source ecosystem for IoT development in VSCode";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=platformio.platformio-ide";
-          homepage = "https://platformio.org/";
-          license = lib.licenses.asl20;
-          maintainers = [ lib.maintainers.therobot2105 ];
-        };
-      };
+      platformio.platformio-vscode-ide = callPackage ./platformio.platformio-vscode-ide {};
 
       pollywoggames.pico8-ls = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/platformio.platformio-vscode-ide/default.nix b/pkgs/applications/editors/vscode/extensions/platformio.platformio-vscode-ide/default.nix
new file mode 100644
index 000000000000..df40bbc84653
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/platformio.platformio-vscode-ide/default.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "platformio-ide";
+    publisher = "platformio";
+    version = "3.3.4";
+    hash = "sha256-qfNz4IYjCmCMFLtAkbGTW5xnsVT8iDnFWjrgkmr2Slk=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/platformio.platformio-ide/changelog";
+    description = "Open source ecosystem for IoT development in VSCode";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=platformio.platformio-ide";
+    homepage = "https://platformio.org/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.therobot2105 ];
+  };
+}
