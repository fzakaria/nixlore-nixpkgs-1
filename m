From: "installer" <installer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tboby.cwtools-vscode: init at 0.10.25
Date: Fri, 14 Mar 2025 12:10:18 +0000
Message-ID: <389790.patch.0f2da8422782@nixpkgs.nixlore.dev>
In-Reply-To: <389790@nixpkgs.nixlore.dev>
References: <389790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389790/commits/0f2da84227826f5a2589bcffdfd3a122d023c1fc
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../tboby.cwtools-vscode/default.nix          | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9fe8ebebfa3a..a28d4e74023c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4949,6 +4949,8 @@ let
         };
       };
 
+      tboby.cwtools-vscode = callPackage ./tboby.cwtools-vscode { };
+
       tomoki1207.pdf = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "pdf";
diff --git a/pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix
new file mode 100644
index 000000000000..a8b86799c554
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/tboby.cwtools-vscode/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "cwtools-vscode";
+    publisher = "tboby";
+    version = "0.10.25";
+    hash = "sha256-TcnS4Cwn+V9hwScpLgUK5u8Jfm89EBv+koUOi1bB0DM=";
+  };
+  meta = {
+    description = "Paradox Language Features for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=tboby.cwtools-vscode";
+    homepage = "https://github.com/cwtools/cwtools-vscode";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.therobot2105 ];
+  };
+}
