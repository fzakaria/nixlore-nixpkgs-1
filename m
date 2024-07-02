From: "Johann Wagner" <johann.wagner@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cloud-init: Allow systemd.network to be enabled if cloud-init.network is disabled
Date: Tue, 02 Jul 2024 17:29:38 +0000
Message-ID: <324102.patch.33c55024dc5d@nixpkgs.nixlore.dev>
In-Reply-To: <324102@nixpkgs.nixlore.dev>
References: <324102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324102/commits/33c55024dc5daaeac05f76724bc6095c65c13082
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/cloud-init.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/cloud-init.nix b/nixos/modules/services/system/cloud-init.nix
index 5d7258cac778..18fe1a12e3b3 100644
--- a/nixos/modules/services/system/cloud-init.nix
+++ b/nixos/modules/services/system/cloud-init.nix
@@ -163,7 +163,7 @@ in
         { text = cfg.config; }
     ;
 
-    systemd.network.enable = cfg.network.enable;
+    systemd.network.enable = mkIf cfg.network.enable true;
 
     systemd.services.cloud-init-local = {
       description = "Initial cloud-init job (pre-networking)";
