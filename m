From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] Remove unneeded store values
Date: Mon, 05 Aug 2024 04:07:20 +0000
Message-ID: <332392.patch.0048ad43dd2b@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/0048ad43dd2b39cf9e2d91aa423c84b63a477a97
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/netboot.nix | 45 +++------------------------------------------
 1 file changed, 3 insertions(+), 42 deletions(-)

diff --git a/systems/netboot.nix b/systems/netboot.nix
index 83eabdd236a4..f512f3b68ccc 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -6,7 +6,7 @@ let
     ];
     config = {
       nix.settings.experimental-features = [ "nix-command" "flakes" ];
-      nix.settings.trusted-users = [ "root" "xnode" ];
+      nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
       documentation = {
         nixos = {
           enable = false;
@@ -44,7 +44,7 @@ let
                               imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/config.nix) /var/lib/openmesh-xnode-admin/config.nix ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/xnodeos) /var/lib/openmesh-xnode-admin/xnodeos/repo/modules/services/openmesh/xnode/admin.nix ;
                               config = {
                                 nix.settings.experimental-features = [ "nix-command" "flakes" ];
-                                nix.settings.trusted-users = [ "root" "xnode" ];
+                                nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
                                 boot.loader.grub.enable=false;
                                 services.openmesh.xnode.admin = {
                                   enable = true;
@@ -65,51 +65,12 @@ let
                             {config, lib, pkgs, modulesPath, ...}: {
                               fileSystems = {
                                 "/" = {
+                                  device = "none";
                                   fsType = "tmpfs";
-                                  options = [ "mode=0755" "size=80%" ];
                                 };
-
-                                "/nix/.ro-store" = {
-                                  fsType = "squashfs";
-                                  device = "/dev/loop0";
-                                  options = [ "loop" ];
-                                  neededForBoot = true;
-                                };
-
-                                "/nix/.rw-store" = {
-                                  fsType = "tmpfs";
-                                  options = [ "mode=0755" ];
-                                  neededForBoot = true;
-                                };
-
-                                "/nix/store" = {
-                                  neededForBoot = true;
-                                  fsType = "overlay";
-                                  device = "overlay";
-                                  options = [
-                                    "lowerdir=/nix/.ro-store"
-                                    "upperdir=/nix/.rw-store/store"
-                                    "workdir=/nix/.rw-store/work"
-                                  ];
-                                };
-
                               };
 
                               networking.useDHCP = lib.mkForce true;
-
-                              boot.initrd = {
-                                availableKernelModules = [
-                                  "squashfs"
-                                  "overlay"
-                                ];
-                                kernelModules = [
-                                  "loop"
-                                  "overlay"
-                                ];
-
-                                network.enable = true;
-                              };
-
                               nixpkgs.hostPlatform=lib.mkDefault "x86_64-linux";
                             }
                             ENDFILE
