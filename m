From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/virtualisation/proxmox-lxc.nix
Date: Sat, 27 Apr 2024 07:39:59 +0000
Message-ID: <307163.patch.37ee764fc9a5@nixpkgs.nixlore.dev>
In-Reply-To: <307163@nixpkgs.nixlore.dev>
References: <307163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307163/commits/37ee764fc9a5307bca100d44aafe0cd0fbedbddb
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-lxc.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
index 0fb5ee30a248..ff1c0972166c 100644
--- a/nixos/modules/virtualisation/proxmox-lxc.nix
+++ b/nixos/modules/virtualisation/proxmox-lxc.nix
@@ -71,8 +71,10 @@ with lib;
       };
 
       systemd = {
-        mounts = mkIf (!cfg.privileged)
-          [{ where = "/sys/kernel/debug"; enable = false; }];
+        mounts = mkIf (!cfg.privileged) [{
+          enable = false;
+          where = "/sys/kernel/debug";
+        }];
         services."getty@".unitConfig.ConditionPathExists = [ "" "/dev/%I" ];
       };
 
