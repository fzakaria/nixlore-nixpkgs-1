From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/44] nixos/services.clickhouse: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:18 +0000
Message-ID: <335647.patch.fa6f1e3ce5d4@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/fa6f1e3ce5d4808284ddf33ecddb3ccd8e1248db
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/clickhouse.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
index 37a1fe5d5b6c..9025b9a86958 100644
--- a/nixos/modules/services/databases/clickhouse.nix
+++ b/nixos/modules/services/databases/clickhouse.nix
@@ -2,7 +2,6 @@
 let
   cfg = config.services.clickhouse;
 in
-with lib;
 {
 
   ###### interface
@@ -11,9 +10,9 @@ with lib;
 
     services.clickhouse = {
 
-      enable = mkEnableOption "ClickHouse database server";
+      enable = lib.mkEnableOption "ClickHouse database server";
 
-      package = mkPackageOption pkgs "clickhouse" { };
+      package = lib.mkPackageOption pkgs "clickhouse" { };
 
     };
 
@@ -22,7 +21,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     users.users.clickhouse = {
       name = "clickhouse";
@@ -71,7 +70,7 @@ with lib;
     environment.systemPackages = [ cfg.package ];
 
     # startup requires a `/etc/localtime` which only if exists if `time.timeZone != null`
-    time.timeZone = mkDefault "UTC";
+    time.timeZone = lib.mkDefault "UTC";
 
   };
 
