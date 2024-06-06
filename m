From: "Nils Van Zuijlen" <nils.van-zuijlen@mailo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: set a group for the fusion inventory agent
Date: Thu, 06 Jun 2024 07:14:17 +0000
Message-ID: <317677.patch.8b4874ba6d88@nixpkgs.nixlore.dev>
In-Reply-To: <317677@nixpkgs.nixlore.dev>
References: <317677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317677/commits/8b4874ba6d888e30b088470360a272b09a1a0b04
X-GitHub-Login: nils-van-zuijlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/fusion-inventory.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/fusion-inventory.nix b/nixos/modules/services/monitoring/fusion-inventory.nix
index 9b65c76ce02e..14b0ce356aff 100644
--- a/nixos/modules/services/monitoring/fusion-inventory.nix
+++ b/nixos/modules/services/monitoring/fusion-inventory.nix
@@ -49,7 +49,9 @@ in {
     users.users.fusion-inventory = {
       description = "FusionInventory user";
       isSystemUser = true;
+      group = "fusion-inventory";
     };
+    users.groups.fusion-inventory = {};
 
     systemd.services.fusion-inventory = {
       description = "Fusion Inventory Agent";
