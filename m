From: "dowdt" <tomas.dowd@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] Made kexec match netboot options
Date: Mon, 05 Aug 2024 04:07:38 +0000
Message-ID: <332392.patch.a421dfa10b55@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/a421dfa10b55502ecca431a01ee22227e727799c
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/kexec.nix | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/systems/kexec.nix b/systems/kexec.nix
index b691ecf1101e..53ca475e06fb 100644
--- a/systems/kexec.nix
+++ b/systems/kexec.nix
@@ -5,6 +5,8 @@ let
       ../repo/modules/services/openmesh/xnode/admin.nix
     ];
     config = {
+      nix.settings.experimental-features = [ "nix-command" "flakes" ];
+      nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
       documentation = {
         nixos = {
           enable = false;
@@ -18,10 +20,12 @@ let
           xnode = {
             admin = {
               enable = true;
+              remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
             };
           };
         };
         getty = {
+          autologinUser = lib.mkForce "xnode";
           greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
         };
       };
@@ -33,6 +37,46 @@ let
       netboot = {
         squashfsCompression = "gzip -Xcompression-level 1";
       };
+      boot = {
+        postBootCommands = ''
+                            cat > /etc/nixos/configuration.nix <<ENDFILE
+                            {config, lib, pkgs, ...}:{
+                              imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/config.nix) /var/lib/openmesh-xnode-admin/config.nix ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/xnodeos) /var/lib/openmesh-xnode-admin/xnodeos/repo/modules/services/openmesh/xnode/admin.nix ;
+                              config = {
+                                nix.settings.experimental-features = [ "nix-command" "flakes" ];
+                                nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
+                                boot.loader.grub.enable=false;
+                                nixpkgs.config.allowUnfree = true;
+                                services.openmesh.xnode.admin = {
+                                  enable = true;
+                                  remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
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
+                                  device = "none";
+                                  fsType = "tmpfs";
+                                };
+                              };
+
+                              networking.useDHCP = lib.mkForce true;
+                              nixpkgs.hostPlatform=lib.mkDefault "x86_64-linux";
+                            }
+                            ENDFILE
+                          '';
+      };
       networking = {
         hostName = "xnode";
       };
