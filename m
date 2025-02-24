From: "Peter Steffey" <peter@steffey.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix NixOS networkd addresses example
Date: Mon, 24 Feb 2025 11:44:25 +0000
Message-ID: <384744.patch.b53c1d89c4e1@nixpkgs.nixlore.dev>
In-Reply-To: <384744@nixpkgs.nixlore.dev>
References: <384744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384744/commits/b53c1d89c4e13b86a99fa7cb98479666d54a73c5
X-GitHub-Login: SteffeyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 1b0e220bd31f..5005eceb15e7 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -2620,7 +2620,7 @@ let
 
     addresses = mkOption {
       default = [ ];
-      example = [ { Address = "192.168.0.100/24"; } ];
+      example = [ { addressConfig = { Address = "192.168.0.100/24"; }; } ];
       type = types.listOf (mkSubsectionType "addressConfig" check.network.sectionAddress);
       description = ''
         A list of address sections to be added to the unit.  See
