From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grub: Only add default device to mirroredBoots if no devices are already specified
Date: Fri, 28 Feb 2025 19:47:46 +0000
Message-ID: <385882.patch.1682e3e602e3@nixpkgs.nixlore.dev>
In-Reply-To: <385882@nixpkgs.nixlore.dev>
References: <385882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385882/commits/1682e3e602e383afea3680eca20a069bc12461c8
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The condition has to be inverted, to make sure no unwanted devices are added when setting custom ones and a default device is present when no devices are specified.
---
 nixos/modules/system/boot/loader/grub/grub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index ebd45729d2bf..955e199f7ca2 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -788,7 +788,7 @@ in
 
       boot.loader.grub.devices = mkIf (cfg.device != "") [ cfg.device ];
 
-      boot.loader.grub.mirroredBoots = mkIf (cfg.devices != [ ]) [
+      boot.loader.grub.mirroredBoots = mkIf (cfg.devices == [ ]) [
         {
           path = "/boot";
           inherit (cfg) devices;
