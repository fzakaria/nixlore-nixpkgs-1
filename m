From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system: fix the systemd-network-wait-online@ template.
Date: Wed, 01 May 2024 16:39:04 +0000
Message-ID: <308323.patch.363e2d88fd92@nixpkgs.nixlore.dev>
In-Reply-To: <308323@nixpkgs.nixlore.dev>
References: <308323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308323/commits/363e2d88fd92ea80e631460435dad8bda5b5b751
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the %i specifier instead of %I. %I doesn't escape any characters
that are significant for the network interfaces, but mangles `-` which
is more common in the interface names.
---
 nixos/modules/system/boot/networkd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index bb899c8d8999..7281968f61d8 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -2919,14 +2919,14 @@ let
       };
 
       systemd.services."systemd-network-wait-online@" = {
-        description = "Wait for Network Interface %I to be Configured";
+        description = "Wait for Network Interface %i to be Configured";
         conflicts = [ "shutdown.target" ];
         requisite = [ "systemd-networkd.service" ];
         after = [ "systemd-networkd.service" ];
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
-          ExecStart = "${config.systemd.package}/lib/systemd/systemd-networkd-wait-online -i %I ${utils.escapeSystemdExecArgs cfg.wait-online.extraArgs}";
+          ExecStart = "${config.systemd.package}/lib/systemd/systemd-networkd-wait-online -i %i ${utils.escapeSystemdExecArgs cfg.wait-online.extraArgs}";
         };
       };
 
