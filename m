From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/proxmox-lxc: fix nixos-rebuild
Date: Sun, 21 Jul 2024 07:10:16 +0000
Message-ID: <328848.patch.38ad1f17e739@nixpkgs.nixlore.dev>
In-Reply-To: <328848@nixpkgs.nixlore.dev>
References: <328848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328848/commits/38ad1f17e739da4afce65718dea33b493fe0d42f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same is being done in lxc-container module.

(cherry picked from commit ceafec213ff2514791848b1999e01ebf17dd6ceb)
---
 nixos/modules/virtualisation/proxmox-lxc.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index d9d60b52e3ae..9a8325f92636 100644
--- a/nixos/modules/virtualisation/proxmox-lxc.nix
+++ b/nixos/modules/virtualisation/proxmox-lxc.nix
@@ -64,6 +64,18 @@ with lib;
         extraCommands = "mkdir -p root etc/systemd/network";
       };
 
+      boot.postBootCommands = ''
+        # After booting, register the contents of the Nix store in the Nix
+        # database.
+        if [ -f /nix-path-registration ]; then
+          ${config.nix.package.out}/bin/nix-store --load-db < /nix-path-registration &&
+          rm /nix-path-registration
+        fi
+
+        # nixos-rebuild also requires a "system" profile
+        ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
+      '';
+
       boot = {
         isContainer = true;
         loader.initScript.enable = true;
