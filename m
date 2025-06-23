From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.miguelsolorio.min-theme: init at 1.5.0
Date: Mon, 23 Jun 2025 13:08:57 +0000
Message-ID: <419254.patch.842e50a0fb23@nixpkgs.nixlore.dev>
In-Reply-To: <419254@nixpkgs.nixlore.dev>
References: <419254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419254/commits/842e50a0fb2385f104645bd4d26990d0c1a76a66
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        |  2 ++
 .../miguelsolorio.min-theme/default.nix          | 16 ++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/miguelsolorio.min-theme/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2be6842a5a42..2de021709a7b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3215,6 +3215,8 @@ let
         };
       };
 
+      miguelsolorio.min-theme = callPackage ./miguelsolorio.min-theme { };
+
       mikestead.dotenv = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "dotenv";
diff --git a/pkgs/applications/editors/vscode/extensions/miguelsolorio.min-theme/default.nix b/pkgs/applications/editors/vscode/extensions/miguelsolorio.min-theme/default.nix
new file mode 100644
index 000000000000..813d2cb552d1
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/miguelsolorio.min-theme/default.nix
@@ -0,0 +1,16 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "min-theme";
+    publisher = "miguelsolorio";
+    version = "1.5.0";
+    hash = "sha256-DF/9OlWmjmnZNRBs2hk0qEWN38RcgacdVl9e75N8ZMY=";
+  };
+  meta = {
+    description = "Minimal theme for VS Code that comes in dark and light";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=miguelsolorio.min-theme";
+    homepage = "https://github.com/miguelsolorio/min-theme";
+    license = lib.licenses.mit;
+  };
+}
