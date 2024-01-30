From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lighthouse: add `package` option to service
Date: Tue, 30 Jan 2024 13:54:38 +0000
Message-ID: <285005.patch.6b3b48cb7cc0@nixpkgs.nixlore.dev>
In-Reply-To: <285005@nixpkgs.nixlore.dev>
References: <285005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285005/commits/6b3b48cb7cc072c3213b7ef51d126bf84231d6e8
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/blockchain/ethereum/lighthouse.nix     | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index 863e737d908a..586cde61e50f 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -207,12 +207,19 @@ in {
         default = "";
         example = "";
       };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.lighthouse;
+        defaultText = literalExpression "pkgs.lighthouse";
+        description = lib.mdDoc "The lighthouse package that should be used.";
+      };
     };
   };
 
   config = mkIf (cfg.beacon.enable || cfg.validator.enable) {
 
-    environment.systemPackages = [ pkgs.lighthouse ] ;
+    environment.systemPackages = [ cfg.package ] ;
 
     networking.firewall = mkIf cfg.beacon.enable {
       allowedTCPPorts = mkIf cfg.beacon.openFirewall [ cfg.beacon.port ];
@@ -229,7 +236,7 @@ in {
         # make sure the chain data directory is created on first run
         mkdir -p ${cfg.beacon.dataDir}/${cfg.network}
 
-        ${pkgs.lighthouse}/bin/lighthouse beacon_node \
+        ${cfg.package}/bin/lighthouse beacon_node \
           --disable-upnp \
           ${lib.optionalString cfg.beacon.disableDepositContractSync "--disable-deposit-contract-sync"} \
           --port ${toString cfg.beacon.port} \
@@ -277,7 +284,7 @@ in {
         # make sure the chain data directory is created on first run
         mkdir -p ${cfg.validator.dataDir}/${cfg.network}
 
-        ${pkgs.lighthouse}/bin/lighthouse validator_client \
+        ${cfg.package}/bin/lighthouse validator_client \
           --network ${cfg.network} \
           --beacon-nodes ${lib.concatStringsSep "," cfg.validator.beaconNodes} \
           --datadir ${cfg.validator.dataDir}/${cfg.network} \
