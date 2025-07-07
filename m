From: "Anton Lydike" <me@antonlydike.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fwupd: add missing lib.mkDefault for EspLocation
Date: Mon, 07 Jul 2025 15:02:46 +0000
Message-ID: <423231.patch.c09f7ff6ac0b@nixpkgs.nixlore.dev>
In-Reply-To: <423231@nixpkgs.nixlore.dev>
References: <423231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423231/commits/c09f7ff6ac0b75c424f90acdf904d2d5aa97d3a6
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/fwupd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index 1c059bf39e64..16be7080dc83 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -184,7 +184,7 @@ in
   config = lib.mkIf cfg.enable {
     # Disable test related plug-ins implicitly so that users do not have to care about them.
     services.fwupd.daemonSettings = {
-      EspLocation = config.boot.loader.efi.efiSysMountPoint;
+      EspLocation = lib.mkDefault config.boot.loader.efi.efiSysMountPoint;
     };
 
     environment.systemPackages = [ cfg.package ];
