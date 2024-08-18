From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] nixos/services.firebird: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:04 +0000
Message-ID: <335603.patch.567aa06ba26a@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/567aa06ba26a6127bf41f846b847d02cfa527e4f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/firebird.nix | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/databases/firebird.nix b/nixos/modules/services/databases/firebird.nix
index 17606218b633..4b2b34ae7b1d 100644
--- a/nixos/modules/services/databases/firebird.nix
+++ b/nixos/modules/services/databases/firebird.nix
@@ -18,9 +18,6 @@
 # however there are no strong reasons to prefer this or the other one AFAIK
 # Eg superserver is said to be most efficiently using resources according to
 # https://www.firebirdsql.org/manual/qsg25-classic-or-super.html
-
-with lib;
-
 let
 
   cfg = config.services.firebird;
@@ -40,34 +37,34 @@ in
 
     services.firebird = {
 
-      enable = mkEnableOption "the Firebird super server";
+      enable = lib.mkEnableOption "the Firebird super server";
 
-      package = mkPackageOption pkgs "firebird" {
+      package = lib.mkPackageOption pkgs "firebird" {
         example = "firebird_3";
         extraDescription = ''
           For SuperServer use override: `pkgs.firebird_3.override { superServer = true; };`
         '';
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         default = 3050;
-        type = types.port;
+        type = lib.types.port;
         description = ''
           Port Firebird uses.
         '';
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "firebird";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           User account under which firebird runs.
         '';
       };
 
-      baseDir = mkOption {
+      baseDir = lib.mkOption {
         default = "/var/lib/firebird";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Location containing data/ and system/ directories.
           data/ stores the databases, system/ stores the password database security2.fdb.
@@ -81,7 +78,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.firebird.enable {
+  config = lib.mkIf config.services.firebird.enable {
 
     environment.systemPackages = [cfg.package];
 
