From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/qemu-vm: remove creation of /etc/nixos
Date: Fri, 23 Feb 2024 00:02:20 +0000
Message-ID: <290730.patch.b6e354f052a7@nixpkgs.nixlore.dev>
In-Reply-To: <290730@nixpkgs.nixlore.dev>
References: <290730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290730/commits/b6e354f052a79bec05432acec5f4810c1239b05f
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc/nixos is already created by stage-2-init.sh
---
 nixos/modules/virtualisation/qemu-vm.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 32a1d47b59fe..bdce2b62a15a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1046,14 +1046,6 @@ in
 
     boot.loader.supportsInitrdSecrets = mkIf (!cfg.useBootLoader) (mkVMOverride false);
 
-    systemd.tmpfiles.settings."10-qemu-vm" = {
-      "/etc/NIXOS".f = {
-        mode = "0644";
-        user = "root";
-        group = "root";
-      };
-    };
-
     # After booting, register the closure of the paths in
     # `virtualisation.additionalPaths' in the Nix database in the VM.  This
     # allows Nix operations to work in the VM.  The path to the
