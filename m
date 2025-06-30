From: "Ivan Kirilov Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero: allow pruning with option
Date: Mon, 30 Jun 2025 16:27:51 +0000
Message-ID: <421289.patch.e21e7e206322@nixpkgs.nixlore.dev>
In-Reply-To: <421289@nixpkgs.nixlore.dev>
References: <421289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421289/commits/e21e7e2063229aab9d5d43c5b99bdfc8c1a1fa17
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/monero.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index 9b73fc9be0fa..f059edc1c6f2 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -45,6 +45,11 @@ let
       ${listToConf "add-priority-node" priorityNodes}
       ${listToConf "add-exclusive-node" exclusiveNodes}
 
+      ${lib.optionalString prune ''
+        prune-blockchain=1
+        sync-pruned-blocks=1
+      ''}
+
       ${extraConfig}
     '';
 
@@ -212,6 +217,15 @@ in
         '';
       };
 
+      prune = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to prune the blockchain.
+          https://www.getmonero.org/resources/moneropedia/pruning.html
+        '';
+      };
+
       extraConfig = lib.mkOption {
         type = lib.types.lines;
         default = "";
