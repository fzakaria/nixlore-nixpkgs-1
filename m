From: "Salar Rahmanian" <code@softinio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.databricks.databricks: init at 2.3.1
Date: Sat, 17 Aug 2024 06:35:17 +0000
Message-ID: <335300.patch.07e989a55c95@nixpkgs.nixlore.dev>
In-Reply-To: <335300@nixpkgs.nixlore.dev>
References: <335300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335300/commits/07e989a55c9556754c4eb6b092f7287aded8a828
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                |  6 ++++++
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 67744b499d8a..9b25bd4bcea8 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -728,6 +728,12 @@ lib.mapAttrs mkLicense ({
     redistributable = false;
   };
 
+  databricks-license = {
+    fullName = "Databricks License";
+    url = "https://www.databricks.com/legal/db-license";
+    free = false;
+  };
+
   fair = {
     fullName = "Fair License";
     spdxId = "Fair";
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 496c39c3b416..5ff8557279cc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1213,6 +1213,23 @@ let
         meta.license = lib.licenses.mit;
       };
 
+      databricks.databricks = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "databricks";
+          publisher = "databricks";
+          version = "2.3.1";
+          hash = "sha256-Qa839ygG8Z3aD/ZSshe2hg0ee3ZFU8xRrJ5E0cUjfCU=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/databricks.databricks/changelog";
+          description = "Databricks extension for Visual Studio Code";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=databricks.databricks";
+          homepage = "https://github.com/databricks/databricks-vscode";
+          license = lib.licenses.databricks-license;
+          maintainers = [ lib.maintainers.softinio ];
+        };
+      };
+
       davidanson.vscode-markdownlint = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-markdownlint";
