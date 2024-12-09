From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hardware.steam-hardware: use steam-devices-udev-rules
Date: Mon, 09 Dec 2024 12:59:38 +0000
Message-ID: <363563.patch.92b3ce1cdd5e@nixpkgs.nixlore.dev>
In-Reply-To: <363563@nixpkgs.nixlore.dev>
References: <363563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363563/commits/92b3ce1cdd5ec15d82d3ae61a34c87e3d6b8d5aa
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ValveSoftware maintains an [udev rules repo][1] to help downstream distributions.

`steam-devices-udev-rules` is created from that, and contains only udev rules.

The udev rules contents are the some as `steam-unwrapped`.

`hardware.steam-hardware.enable` option is also useful for apps like
`cemu` and `rpcs3`, after this, it can be enabled without enabling
`nixpkgs.config.allowUnfree` and installing `steam-unwrapped`.

[1]: https://github.com/ValveSoftware/steam-devices
---
 nixos/modules/hardware/steam-hardware.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/steam-hardware.nix b/nixos/modules/hardware/steam-hardware.nix
index bd1e6ae8f708..009bf3420825 100644
--- a/nixos/modules/hardware/steam-hardware.nix
+++ b/nixos/modules/hardware/steam-hardware.nix
@@ -16,7 +16,7 @@ in
 
   config = lib.mkIf cfg.enable {
     services.udev.packages = [
-      pkgs.steam-unwrapped
+      pkgs.steam-devices-udev-rules
     ];
 
     # The uinput module needs to be loaded in order to trigger the udev rules
