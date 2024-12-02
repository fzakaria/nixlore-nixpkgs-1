From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/53] nixos/services.namecoind: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:27 +0000
Message-ID: <361256.patch.cacdd0e64aba@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/cacdd0e64aba6e3a52028e44ffa6a3fea53bc411
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/namecoind.nix | 59 +++++++++----------
 1 file changed, 28 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/networking/namecoind.nix b/nixos/modules/services/networking/namecoind.nix
index 77de4fa6cb6f..b4bd20a1d440 100644
--- a/nixos/modules/services/networking/namecoind.nix
+++ b/nixos/modules/services/networking/namecoind.nix
@@ -4,16 +4,13 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.namecoind;
   dataDir = "/var/lib/namecoind";
   useSSL = (cfg.rpc.certificate != null) && (cfg.rpc.key != null);
   useRPC = (cfg.rpc.user != null) && (cfg.rpc.password != null);
 
-  listToConf = option: list: concatMapStrings (value: "${option}=${value}\n") list;
+  listToConf = option: list: lib.concatMapStrings (value: "${option}=${value}\n") list;
 
   configFile = pkgs.writeText "namecoin.conf" (
     ''
@@ -26,14 +23,14 @@ let
       ${listToConf "addnode" cfg.extraNodes}
       ${listToConf "connect" cfg.trustedNodes}
     ''
-    + optionalString useRPC ''
+    + lib.optionalString useRPC ''
       rpcbind=${cfg.rpc.address}
       rpcport=${toString cfg.rpc.port}
       rpcuser=${cfg.rpc.user}
       rpcpassword=${cfg.rpc.password}
       ${listToConf "rpcallowip" cfg.rpc.allowFrom}
     ''
-    + optionalString useSSL ''
+    + lib.optionalString useSSL ''
       rpcssl=1
       rpcsslcertificatechainfile=${cfg.rpc.certificate}
       rpcsslprivatekeyfile=${cfg.rpc.key}
@@ -51,10 +48,10 @@ in
 
     services.namecoind = {
 
-      enable = mkEnableOption "namecoind, Namecoin client";
+      enable = lib.mkEnableOption "namecoind, Namecoin client";
 
-      wallet = mkOption {
-        type = types.path;
+      wallet = lib.mkOption {
+        type = lib.types.path;
         default = "${dataDir}/wallet.dat";
         description = ''
           Wallet file. The ownership of the file has to be
@@ -62,24 +59,24 @@ in
         '';
       };
 
-      generate = mkOption {
-        type = types.bool;
+      generate = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to generate (mine) Namecoins.
         '';
       };
 
-      extraNodes = mkOption {
-        type = types.listOf types.str;
+      extraNodes = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           List of additional peer IP addresses to connect to.
         '';
       };
 
-      trustedNodes = mkOption {
-        type = types.listOf types.str;
+      trustedNodes = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           List of the only peer IP addresses to connect to. If specified
@@ -87,40 +84,40 @@ in
         '';
       };
 
-      rpc.user = mkOption {
-        type = types.nullOr types.str;
+      rpc.user = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           User name for RPC connections.
         '';
       };
 
-      rpc.password = mkOption {
-        type = types.nullOr types.str;
+      rpc.password = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Password for RPC connections.
         '';
       };
 
-      rpc.address = mkOption {
-        type = types.str;
+      rpc.address = lib.mkOption {
+        type = lib.types.str;
         default = "0.0.0.0";
         description = ''
           IP address the RPC server will bind to.
         '';
       };
 
-      rpc.port = mkOption {
-        type = types.port;
+      rpc.port = lib.mkOption {
+        type = lib.types.port;
         default = 8332;
         description = ''
           Port the RPC server will bind to.
         '';
       };
 
-      rpc.certificate = mkOption {
-        type = types.nullOr types.path;
+      rpc.certificate = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/var/lib/namecoind/server.cert";
         description = ''
@@ -128,8 +125,8 @@ in
         '';
       };
 
-      rpc.key = mkOption {
-        type = types.nullOr types.path;
+      rpc.key = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/var/lib/namecoind/server.pem";
         description = ''
@@ -137,8 +134,8 @@ in
         '';
       };
 
-      rpc.allowFrom = mkOption {
-        type = types.listOf types.str;
+      rpc.allowFrom = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "127.0.0.1" ];
         description = ''
           List of IP address ranges allowed to use the RPC API.
@@ -152,7 +149,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     users.users.namecoin = {
       uid = config.ids.uids.namecoin;
@@ -185,7 +182,7 @@ in
         Restart = "always";
       };
 
-      preStart = optionalString (cfg.wallet != "${dataDir}/wallet.dat") ''
+      preStart = lib.optionalString (cfg.wallet != "${dataDir}/wallet.dat") ''
         # check wallet file permissions
         if [ "$(stat --printf '%u' ${cfg.wallet})" != "${toString config.ids.uids.namecoin}" \
            -o "$(stat --printf '%g' ${cfg.wallet})" != "${toString config.ids.gids.namecoin}" \
