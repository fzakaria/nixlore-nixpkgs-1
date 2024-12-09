From: "Illia Ostapyshyn" <illia@yshyn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: set permissions for tmpfs root
Date: Mon, 09 Dec 2024 16:14:25 +0000
Message-ID: <363628.patch.43300fe72a15@nixpkgs.nixlore.dev>
In-Reply-To: <363628@nixpkgs.nixlore.dev>
References: <363628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363628/commits/43300fe72a15df8c6199b1c7c93ca7cdbea39daa
X-GitHub-Login: iostapyshyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

World-writable fs root breaks ssh key authentication (and likely other
programs).
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index be0f9afb0e5d..763ccb5cecaf 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1267,6 +1267,7 @@ in
               {
                 device = "tmpfs";
                 fsType = "tmpfs";
+                options = [ "mode=755" ];
               }
             else
               {
