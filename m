From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] azure-common: take networkmanager users into account for accelerated networking
Date: Fri, 09 Aug 2024 17:55:30 +0000
Message-ID: <333508.patch.94683f9e55d4@nixpkgs.nixlore.dev>
In-Reply-To: <333508@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508/commits/94683f9e55d47996b7403791863143f7afad8a51
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index cdb848950dc2..d8d835dd303d 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -30,6 +30,8 @@ in
       matchConfig.Driver = mlxDrivers;
       linkConfig.Unmanaged = "yes";
     };
+    networking.networkmanager.unmanaged = lib.mkIf cfg.acceleratedNetworking
+      (builtins.map (drv: "driver:${drv}") mlxDrivers);
 
     # Generate a GRUB menu.
     boot.loader.grub.device = "/dev/sda";
