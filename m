From: "lheintzmann1" <lheintzmann1@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] vscode-extensions.teros-technology.teroshdl: init at 7.0.3
Date: Tue, 20 May 2025 17:53:25 +0000
Message-ID: <409137.patch.618e792f3c19@nixpkgs.nixlore.dev>
In-Reply-To: <409137@nixpkgs.nixlore.dev>
References: <409137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409137/commits/618e792f3c19c84220175b390f1c8cddcd33c665
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../teros-technology-teroshdl/default.nix     | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/teros-technology-teroshdl/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 10ac55d3959d..3ead0f241e3c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4824,6 +4824,8 @@ let
 
       tekumara.typos-vscode = callPackage ./tekumara.typos-vscode { };
 
+      teros-technology.teroshdl = callPackage ./teros-technology-teroshdl { };
+
       theangryepicbanana.language-pascal = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "language-pascal";
diff --git a/pkgs/applications/editors/vscode/extensions/teros-technology-teroshdl/default.nix b/pkgs/applications/editors/vscode/extensions/teros-technology-teroshdl/default.nix
new file mode 100644
index 000000000000..16dc4647a67a
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/teros-technology-teroshdl/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "teroshdl";
+    publisher = "teros-technology";
+    version = "7.0.3";
+    hash = "sha256-Bt31ia0X4sQQfREq8PPVEGt/oGe/Oob0yQbYkwNRSsk=";
+  };
+
+  meta = {
+    changelog = "https://github.com/TerosTechnology/vscode-terosHDL/releases";
+    description = "Visual Studio Code extension for HDL developments (SystemVerilog/Verilog/VHDL)";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=teros-technology.teroshdl";
+    homepage = "https://github.com/TerosTechnology/vscode-terosHDL";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ lheintzmann1 ];
+  };
+}
