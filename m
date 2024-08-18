From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nixos/services.erigon: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:34 +0000
Message-ID: <335631.patch.bf759e5dd4fd@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/bf759e5dd4fd13351c9b67e746d14dc8893e69c0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/blockchain/ethereum/erigon.nix   | 42 +++++++++----------
 1 file changed, 20 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/erigon.nix b/nixos/modules/services/blockchain/ethereum/erigon.nix
index 24705b3433df..5ac952339151 100644
--- a/nixos/modules/services/blockchain/ethereum/erigon.nix
+++ b/nixos/modules/services/blockchain/ethereum/erigon.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
 
   cfg = config.services.erigon;
@@ -11,18 +9,18 @@ in {
 
   options = {
     services.erigon = {
-      enable = mkEnableOption "Ethereum implementation on the efficiency frontier";
+      enable = lib.mkEnableOption "Ethereum implementation on the efficiency frontier";
 
-      package = mkPackageOption pkgs "erigon" { };
+      package = lib.mkPackageOption pkgs "erigon" { };
 
-      extraArgs = mkOption {
-        type = types.listOf types.str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = "Additional arguments passed to Erigon";
         default = [ ];
       };
 
-      secretJwtPath = mkOption {
-        type = types.path;
+      secretJwtPath = lib.mkOption {
+        type = lib.types.path;
         description = ''
           Path to the secret jwt used for the http api authentication.
         '';
@@ -30,7 +28,7 @@ in {
         example = "config.age.secrets.ERIGON_JWT.path";
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         description = ''
           Configuration for Erigon
           Refer to <https://github.com/ledgerwatch/erigon#usage> for details on supported values.
@@ -52,7 +50,7 @@ in {
           "log.console.verbosity" = 3; # info
         };
 
-        defaultText = literalExpression ''
+        defaultText = lib.literalExpression ''
           {
             datadir = "/var/lib/erigon";
             chain = "mainnet";
@@ -71,20 +69,20 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     # Default values are the same as in the binary, they are just written here for convenience.
     services.erigon.settings = {
-      datadir = mkDefault "/var/lib/erigon";
-      chain = mkDefault "mainnet";
-      http = mkDefault true;
-      "http.port" = mkDefault 8545;
-      "http.api" = mkDefault ["eth" "debug" "net" "trace" "web3" "erigon"];
-      ws = mkDefault true;
-      port = mkDefault 30303;
-      "authrpc.port" = mkDefault 8551;
-      "torrent.port" = mkDefault 42069;
-      "private.api.addr" = mkDefault "localhost:9090";
-      "log.console.verbosity" = mkDefault 3; # info
+      datadir = lib.mkDefault "/var/lib/erigon";
+      chain = lib.mkDefault "mainnet";
+      http = lib.mkDefault true;
+      "http.port" = lib.mkDefault 8545;
+      "http.api" = lib.mkDefault ["eth" "debug" "net" "trace" "web3" "erigon"];
+      ws = lib.mkDefault true;
+      port = lib.mkDefault 30303;
+      "authrpc.port" = lib.mkDefault 8551;
+      "torrent.port" = lib.mkDefault 42069;
+      "private.api.addr" = lib.mkDefault "localhost:9090";
+      "log.console.verbosity" = lib.mkDefault 3; # info
     };
 
     systemd.services.erigon = {
