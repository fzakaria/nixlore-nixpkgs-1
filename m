From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/proxmox-lxc: fix getty start
Date: Sun, 21 Jul 2024 07:10:15 +0000
Message-ID: <328848.patch.6ab0cafeae64@nixpkgs.nixlore.dev>
In-Reply-To: <328848@nixpkgs.nixlore.dev>
References: <328848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328848/commits/6ab0cafeae6481b66c87835866b0a4265db3e3d9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise there is no getty on tty1 in Proxmox.

(cherry picked from commit c501d3fa9798c3e198369a76b6b2cc7fcf6faf62)
---
 nixos/modules/virtualisation/proxmox-lxc.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index f5a3e9941566..d9d60b52e3ae 100644
--- a/nixos/modules/virtualisation/proxmox-lxc.nix
+++ b/nixos/modules/virtualisation/proxmox-lxc.nix
@@ -99,10 +99,16 @@ with lib;
             where = "/sys/kernel/debug";
           }
         ];
-        services."getty@".unitConfig.ConditionPathExists = [
+
+        # By default only starts getty on tty0 but first on LXC is tty1
+        services."autovt@".unitConfig.ConditionPathExists = [
           ""
           "/dev/%I"
         ];
+
+        # These are disabled by `console.enable` but console via tty is the default in Proxmox
+        services."getty@tty1".enable = lib.mkForce true;
+        services."autovt@".enable = lib.mkForce true;
       };
 
     };
