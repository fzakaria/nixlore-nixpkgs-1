From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] nixos/services.irqbalance: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:52 +0000
Message-ID: <335603.patch.d71be6eda5e2@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/d71be6eda5e2a95d9ce93bbba8ee5f8c3c2b835e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/irqbalance.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/irqbalance.nix b/nixos/modules/services/hardware/irqbalance.nix
index c79e0eb83ece..42878725cca3 100644
--- a/nixos/modules/services/hardware/irqbalance.nix
+++ b/nixos/modules/services/hardware/irqbalance.nix
@@ -1,17 +1,14 @@
 #
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.irqbalance;
 
 in
 {
-  options.services.irqbalance.enable = mkEnableOption "irqbalance daemon";
+  options.services.irqbalance.enable = lib.mkEnableOption "irqbalance daemon";
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ pkgs.irqbalance ];
 
