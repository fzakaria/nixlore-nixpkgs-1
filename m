From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] nixos/services.geth: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:35 +0000
Message-ID: <335631.patch.1674361601ee@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/1674361601ee77fc6b1765b38a2c79a600259f46
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/blockchain/ethereum/geth.nix     | 101 +++++++++---------
 1 file changed, 49 insertions(+), 52 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
index f2a7e080ada1..adf9fc1db32a 100644
--- a/nixos/modules/services/blockchain/ethereum/geth.nix
+++ b/nixos/modules/services/blockchain/ethereum/geth.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   eachGeth = config.services.geth;
 
@@ -11,28 +8,28 @@ let
 
       enable = lib.mkEnableOption "Go Ethereum Node";
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 30303;
         description = "Port number Go Ethereum will be listening on, both TCP and UDP.";
       };
 
       http = {
         enable = lib.mkEnableOption "Go Ethereum HTTP API";
-        address = mkOption {
-          type = types.str;
+        address = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1";
           description = "Listen address of Go Ethereum HTTP API.";
         };
 
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 8545;
           description = "Port number of Go Ethereum HTTP API.";
         };
 
-        apis = mkOption {
-          type = types.nullOr (types.listOf types.str);
+        apis = lib.mkOption {
+          type = lib.types.nullOr (lib.types.listOf lib.types.str);
           default = null;
           description = "APIs to enable over WebSocket";
           example = ["net" "eth"];
@@ -41,20 +38,20 @@ let
 
       websocket = {
         enable = lib.mkEnableOption "Go Ethereum WebSocket API";
-        address = mkOption {
-          type = types.str;
+        address = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1";
           description = "Listen address of Go Ethereum WebSocket API.";
         };
 
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 8546;
           description = "Port number of Go Ethereum WebSocket API.";
         };
 
-        apis = mkOption {
-          type = types.nullOr (types.listOf types.str);
+        apis = lib.mkOption {
+          type = lib.types.nullOr (lib.types.listOf lib.types.str);
           default = null;
           description = "APIs to enable over WebSocket";
           example = ["net" "eth"];
@@ -63,27 +60,27 @@ let
 
       authrpc = {
         enable = lib.mkEnableOption "Go Ethereum Auth RPC API";
-        address = mkOption {
-          type = types.str;
+        address = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1";
           description = "Listen address of Go Ethereum Auth RPC API.";
         };
 
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 8551;
           description = "Port number of Go Ethereum Auth RPC API.";
         };
 
-        vhosts = mkOption {
-          type = types.nullOr (types.listOf types.str);
+        vhosts = lib.mkOption {
+          type = lib.types.nullOr (lib.types.listOf lib.types.str);
           default = ["localhost"];
           description = "List of virtual hostnames from which to accept requests.";
           example = ["localhost" "geth.example.org"];
         };
 
-        jwtsecret = mkOption {
-          type = types.str;
+        jwtsecret = lib.mkOption {
+          type = lib.types.str;
           default = "";
           description = "Path to a JWT secret for authenticated RPC endpoint.";
           example = "/var/run/geth/jwtsecret";
@@ -92,50 +89,50 @@ let
 
       metrics = {
         enable = lib.mkEnableOption "Go Ethereum prometheus metrics";
-        address = mkOption {
-          type = types.str;
+        address = lib.mkOption {
+          type = lib.types.str;
           default = "127.0.0.1";
           description = "Listen address of Go Ethereum metrics service.";
         };
 
-        port = mkOption {
-          type = types.port;
+        port = lib.mkOption {
+          type = lib.types.port;
           default = 6060;
           description = "Port number of Go Ethereum metrics service.";
         };
       };
 
-      network = mkOption {
-        type = types.nullOr (types.enum [ "goerli" "rinkeby" "yolov2" "ropsten" ]);
+      network = lib.mkOption {
+        type = lib.types.nullOr (lib.types.enum [ "goerli" "rinkeby" "yolov2" "ropsten" ]);
         default = null;
         description = "The network to connect to. Mainnet (null) is the default ethereum network.";
       };
 
-      syncmode = mkOption {
-        type = types.enum [ "snap" "fast" "full" "light" ];
+      syncmode = lib.mkOption {
+        type = lib.types.enum [ "snap" "fast" "full" "light" ];
         default = "snap";
         description = "Blockchain sync mode.";
       };
 
-      gcmode = mkOption {
-        type = types.enum [ "full" "archive" ];
+      gcmode = lib.mkOption {
+        type = lib.types.enum [ "full" "archive" ];
         default = "full";
         description = "Blockchain garbage collection mode.";
       };
 
-      maxpeers = mkOption {
-        type = types.int;
+      maxpeers = lib.mkOption {
+        type = lib.types.int;
         default = 50;
         description = "Maximum peers to connect to.";
       };
 
-      extraArgs = mkOption {
-        type = types.listOf types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = "Additional arguments passed to Go Ethereum.";
         default = [];
       };
 
-      package = mkPackageOption pkgs [ "go-ethereum" "geth" ] { };
+      package = lib.mkPackageOption pkgs [ "go-ethereum" "geth" ] { };
     };
   };
 in
@@ -145,8 +142,8 @@ in
   ###### interface
 
   options = {
-    services.geth = mkOption {
-      type = types.attrsOf (types.submodule gethOpts);
+    services.geth = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule gethOpts);
       default = {};
       description = "Specification of one or more geth instances.";
     };
@@ -154,17 +151,17 @@ in
 
   ###### implementation
 
-  config = mkIf (eachGeth != {}) {
+  config = lib.mkIf (eachGeth != {}) {
 
-    environment.systemPackages = flatten (mapAttrsToList (gethName: cfg: [
+    environment.systemPackages = lib.flatten (lib.mapAttrsToList (gethName: cfg: [
       cfg.package
     ]) eachGeth);
 
-    systemd.services = mapAttrs' (gethName: cfg: let
+    systemd.services = lib.mapAttrs' (gethName: cfg: let
       stateDir = "goethereum/${gethName}/${if (cfg.network == null) then "mainnet" else cfg.network}";
       dataDir = "/var/lib/${stateDir}";
     in (
-      nameValuePair "geth-${gethName}" (mkIf cfg.enable {
+      lib.nameValuePair "geth-${gethName}" (lib.mkIf cfg.enable {
       description = "Go Ethereum node (${gethName})";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
@@ -186,16 +183,16 @@ in
         ${cfg.package}/bin/geth \
           --nousb \
           --ipcdisable \
-          ${optionalString (cfg.network != null) ''--${cfg.network}''} \
+          ${lib.optionalString (cfg.network != null) ''--${cfg.network}''} \
           --syncmode ${cfg.syncmode} \
           --gcmode ${cfg.gcmode} \
           --port ${toString cfg.port} \
           --maxpeers ${toString cfg.maxpeers} \
-          ${optionalString cfg.http.enable ''--http --http.addr ${cfg.http.address} --http.port ${toString cfg.http.port}''} \
-          ${optionalString (cfg.http.apis != null) ''--http.api ${lib.concatStringsSep "," cfg.http.apis}''} \
-          ${optionalString cfg.websocket.enable ''--ws --ws.addr ${cfg.websocket.address} --ws.port ${toString cfg.websocket.port}''} \
-          ${optionalString (cfg.websocket.apis != null) ''--ws.api ${lib.concatStringsSep "," cfg.websocket.apis}''} \
-          ${optionalString cfg.metrics.enable ''--metrics --metrics.addr ${cfg.metrics.address} --metrics.port ${toString cfg.metrics.port}''} \
+          ${lib.optionalString cfg.http.enable ''--http --http.addr ${cfg.http.address} --http.port ${toString cfg.http.port}''} \
+          ${lib.optionalString (cfg.http.apis != null) ''--http.api ${lib.concatStringsSep "," cfg.http.apis}''} \
+          ${lib.optionalString cfg.websocket.enable ''--ws --ws.addr ${cfg.websocket.address} --ws.port ${toString cfg.websocket.port}''} \
+          ${lib.optionalString (cfg.websocket.apis != null) ''--ws.api ${lib.concatStringsSep "," cfg.websocket.apis}''} \
+          ${lib.optionalString cfg.metrics.enable ''--metrics --metrics.addr ${cfg.metrics.address} --metrics.port ${toString cfg.metrics.port}''} \
           --authrpc.addr ${cfg.authrpc.address} --authrpc.port ${toString cfg.authrpc.port} --authrpc.vhosts ${lib.concatStringsSep "," cfg.authrpc.vhosts} \
           ${if (cfg.authrpc.jwtsecret != "") then ''--authrpc.jwtsecret ${cfg.authrpc.jwtsecret}'' else ''--authrpc.jwtsecret ${dataDir}/geth/jwtsecret''} \
           ${lib.escapeShellArgs cfg.extraArgs} \
