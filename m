From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/56] nixos/services.zerotierone: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:02 +0000
Message-ID: <337780.patch.bb68d794c4eb@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/bb68d794c4eb46e47cbc8ea2a6d9d127a8df1b61
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/zerotierone.nix       | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index ad6a74cc1b44..cb5269e7eada 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.zerotierone;
 
@@ -15,12 +12,12 @@ let
   localConfFilePath = "/var/lib/zerotier-one/local.conf";
 in
 {
-  options.services.zerotierone.enable = mkEnableOption "ZeroTierOne";
+  options.services.zerotierone.enable = lib.mkEnableOption "ZeroTierOne";
 
-  options.services.zerotierone.joinNetworks = mkOption {
+  options.services.zerotierone.joinNetworks = lib.mkOption {
     default = [ ];
     example = [ "a8a2c3c10c1a68de" ];
-    type = types.listOf types.str;
+    type = lib.types.listOf lib.types.str;
     description = ''
       List of ZeroTier Network IDs to join on startup.
       Note that networks are only ever joined, but not automatically left after removing them from the list.
@@ -28,17 +25,17 @@ in
     '';
   };
 
-  options.services.zerotierone.port = mkOption {
+  options.services.zerotierone.port = lib.mkOption {
     default = 9993;
-    type = types.port;
+    type = lib.types.port;
     description = ''
       Network port used by ZeroTier.
     '';
   };
 
-  options.services.zerotierone.package = mkPackageOption pkgs "zerotierone" { };
+  options.services.zerotierone.package = lib.mkPackageOption pkgs "zerotierone" { };
 
-  options.services.zerotierone.localConf = mkOption {
+  options.services.zerotierone.localConf = lib.mkOption {
     default = { };
     description = ''
       Optional configuration to be written to the Zerotier JSON-based local.conf.
@@ -51,7 +48,7 @@ in
     type = settingsFormat.type;
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.zerotierone = {
       description = "ZeroTierOne";
 
@@ -72,7 +69,7 @@ in
             rm ${localConfFilePath}
           fi
         ''
-        + (concatMapStrings (netId: ''
+        + (lib.concatMapStrings (netId: ''
           touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
         '') cfg.joinNetworks)
         + lib.optionalString (cfg.localConf != { }) ''
