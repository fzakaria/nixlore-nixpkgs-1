From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] configure system for rebuild
Date: Tue, 13 Aug 2024 06:40:15 +0000
Message-ID: <334319.patch.60eef113368e@nixpkgs.nixlore.dev>
In-Reply-To: <334319@nixpkgs.nixlore.dev>
References: <334319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334319/commits/60eef113368ef4e7ea8699a1dd7f364709d6483e
X-GitHub-Login: dowdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/openmesh/xnode/admin.nix |  1 +
 systems/netboot.nix                           | 78 ++++++++++++++++++-
 2 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 93c082767523..5a105de19d05 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -54,6 +54,7 @@ in
 
       serviceConfig = {
         ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir}/${cfg.localStateFilename} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
+        ExecStartPre = ''${lib.getExe pkgs.git} clone https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
diff --git a/systems/netboot.nix b/systems/netboot.nix
index fdec1f0a03f6..ed5971346084 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -24,6 +24,7 @@ let
           };
         };
         getty = {
+          autologinUser = lib.mkForce "xnode";
           greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
         };
       };
@@ -36,7 +37,82 @@ let
         squashfsCompression = "gzip -Xcompression-level 1";
       };
       boot = {
-        postBootCommands = ''echo '{config,lib,pkgs,...}:{imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/config.nix) /var/lib/openmesh-xnode-admin/config.nix; boot.loader.grub.enable=false;}' > /etc/nixos/configuration.nix && echo '{config,lib,pkgs,modulesPath,...}:{fileSystems."/"={device="tmpfs";fsType="tmpfs";};nixpkgs.hostPlatform=lib.mkDefault "x86_64-linux";}' > /etc/nixos/hardware-configuration.nix'';
+        postBootCommands = ''
+                            cat > /etc/nixos/configuration.nix <<ENDFILE
+                            {config, lib, pkgs, ...}:{
+                              imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/config.nix) /var/lib/openmesh-xnode-admin/config.nix ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/xnodeos) /var/lib/openmesh-xnode-admin/xnodeos/repo/modules/services/openmesh/xnode/admin.nix ;
+                              config = {
+                                nix.settings.experimental-features = [ "nix-command" "flakes" ];
+                                boot.loader.grub.enable=false;
+                                services.openmesh.xnode.admin = {
+                                  enable = true;
+                                  remoteDir = "https://dpl-backend-staging.up.railway.app/xnodes/functions";
+                                };
+                                users.users = {
+                                  "xnode" = {
+                                    isNormalUser = true;
+                                    password = "xnode";
+                                    extraGroups = [ "wheel" ];
+                                  };
+                                };
+                              };
+                            }
+                            ENDFILE
+
+                            cat > /etc/nixos/hardware-configuration.nix <<ENDFILE
+                            {config, lib, pkgs, modulesPath, ...}: {
+                              fileSystems = {
+                                "/" = {
+                                  fsType = "tmpfs";
+                                  options = [ "mode=0755" "size=80%" ];
+                                };
+
+                                "/nix/.ro-store" = {
+                                  fsType = "squashfs";
+                                  device = "/dev/loop0";
+                                  options = [ "loop" ];
+                                  neededForBoot = true;
+                                };
+
+                                "/nix/.rw-store" = {
+                                  fsType = "tmpfs";
+                                  options = [ "mode=0755" ];
+                                  neededForBoot = true;
+                                };
+
+                                "/nix/store" = {
+                                  neededForBoot = true;
+                                  fsType = "overlay";
+                                  device = "overlay";
+                                  options = [
+                                    "lowerdir=/nix/.ro-store"
+                                    "upperdir=/nix/.rw-store/store"
+                                    "workdir=/nix/.rw-store/work"
+                                  ];
+                                };
+
+                              };
+
+                              networking.useDHCP = lib.mkForce true;
+
+                              boot.initrd = {
+                                availableKernelModules = [
+                                  # To mount /nix/store
+                                  "squashfs"
+                                  "overlay"
+                                ];
+                                kernelModules = [
+                                  "loop"
+                                  "overlay"
+                                ];
+
+                                network.enable = true;
+                              };
+
+                              nixpkgs.hostPlatform=lib.mkDefault "x86_64-linux";
+                            }
+                            ENDFILE
+                          '';
       };
       networking = {
         hostName = "xnode";
