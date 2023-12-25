From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] azure-cli: add passthru function to override extensions
Date: Mon, 25 Dec 2023 12:07:43 +0000
Message-ID: <276695.patch.d6030ed90c5a@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695/commits/d6030ed90c5aee2965d781f9b9e64abf18324dd8
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some syntactical sugar for easy overrides.
---
 pkgs/tools/admin/azure-cli/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
index e787692dd352..9741dd1256fb 100644
--- a/pkgs/tools/admin/azure-cli/default.nix
+++ b/pkgs/tools/admin/azure-cli/default.nix
@@ -13,6 +13,8 @@
 
   # List of extensions/plugins to include.
 , withExtensions ? [ ]
+
+, azure-cli
 }:
 
 let
@@ -337,6 +339,7 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage {
 
   passthru = {
     inherit extensions;
+    withExtensions = extensions: azure-cli.override { withExtensions = extensions; };
   };
 
   meta = with lib; {
