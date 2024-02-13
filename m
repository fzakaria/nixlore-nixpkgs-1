From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/ferretdb: move default settings to options
Date: Tue, 13 Feb 2024 09:57:02 +0000
Message-ID: <288493.patch.ccd19c450354@nixpkgs.nixlore.dev>
In-Reply-To: <288493@nixpkgs.nixlore.dev>
References: <288493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288493/commits/ccd19c45035481a60f8b20e53a39d51033f7beb2
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that they are documented in the options list
---
 nixos/modules/services/databases/ferretdb.nix | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/databases/ferretdb.nix b/nixos/modules/services/databases/ferretdb.nix
index a7e3fa81c48f..21754b3d1bbc 100644
--- a/nixos/modules/services/databases/ferretdb.nix
+++ b/nixos/modules/services/databases/ferretdb.nix
@@ -19,8 +19,22 @@ in
       };
 
       settings = lib.mkOption {
-        type =
-          lib.types.submodule { freeformType = with lib.types; attrsOf str; };
+        type = lib.types.submodule {
+          freeformType = with lib.types; attrsOf str;
+          options = {
+            FERRETDB_HANDLER  = lib.mkOption {
+              type = lib.types.enum [ "sqlite" "pg" ];
+              default = "sqlite";
+              description = "Backend handler";
+            };
+
+            FERRETDB_SQLITE_URL = lib.mkOption {
+              type = lib.types.str;
+              default = "file:/var/lib/ferretdb/";
+              description = "SQLite URI (directory) for 'sqlite' handler";
+            };
+          };
+        };
         example = {
           FERRETDB_LOG_LEVEL = "warn";
           FERRETDB_MODE = "normal";
@@ -36,11 +50,7 @@ in
 
   config = lib.mkIf cfg.enable
     {
-
-      services.ferretdb.settings = {
-        FERRETDB_HANDLER = lib.mkDefault "sqlite";
-        FERRETDB_SQLITE_URL = lib.mkDefault "file:/var/lib/ferretdb/";
-      };
+      services.ferretdb.settings = { };
 
       systemd.services.ferretdb = {
         description = "FerretDB";
