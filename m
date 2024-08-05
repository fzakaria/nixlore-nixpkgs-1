From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] abstracted common nix configuration
Date: Mon, 05 Aug 2024 04:07:39 +0000
Message-ID: <332392.patch.5469ec02dda8@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/5469ec02dda8b14eee20c90070e13a9707f9501a
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/iso.nix          | 60 +------------------------
 systems/kexec.nix        | 48 +-------------------
 systems/netboot.nix      | 94 ++--------------------------------------
 systems/xnode-common.nix | 88 +++++++++++++++++++++++++++++++++++++
 4 files changed, 93 insertions(+), 197 deletions(-)
 create mode 100644 systems/xnode-common.nix

diff --git a/systems/iso.nix b/systems/iso.nix
index 73c7925f9a47..394456299d79 100644
--- a/systems/iso.nix
+++ b/systems/iso.nix
@@ -1,64 +1,6 @@
 { inputs, ... }@flakeContext:
 let
-  isoModule = { config, lib, pkgs, ... }: {
-    imports = [
-      ../repo/modules/services/openmesh/xnode/admin.nix
-    ];
-    config = {
-      documentation = {
-        nixos = {
-          enable = false;
-        };
-        doc = {
-          enable = false;
-        };
-      };
-      services = {
-        getty = {
-          greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
-        };
-        openmesh = {
-          xnode = {
-            admin = {
-              enable = true;
-            };
-          };
-        };
-      };
-      boot = {
-        loader = {
-          timeout = lib.mkForce 1;
-          grub = {
-            timeoutStyle = lib.mkForce "countdown";
-          };
-        };
-      };
-      isoImage = {
-        forceTextMode = true;
-        makeBiosBootable = true;
-        makeEfiBootable = true;
-        makeUsbBootable = true;
-        squashfsCompression = "gzip -Xcompression-level 1";
-      };
-      environment = {
-        systemPackages = with pkgs; [
-          nyancat
-        ];
-      };
-      networking = {
-        hostName = "xnode";
-      };
-      users = {
-        users = {
-          "xnode" = {
-            isNormalUser = true;
-            password = "xnode";
-            extraGroups = [ "wheel" ];
-          };
-        };
-      };
-    };
-  };
+  isoModule = import ./xnode-common.nix;
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/systems/kexec.nix b/systems/kexec.nix
index b691ecf1101e..73d5e2e81441 100644
--- a/systems/kexec.nix
+++ b/systems/kexec.nix
@@ -1,52 +1,6 @@
 { inputs, ... }@flakeContext:
 let
-  kexec = { config, lib, pkgs, ... }: {
-    imports = [
-      ../repo/modules/services/openmesh/xnode/admin.nix
-    ];
-    config = {
-      documentation = {
-        nixos = {
-          enable = false;
-        };
-        doc = {
-          enable = false;
-        };
-      };
-      services = {
-        openmesh = {
-          xnode = {
-            admin = {
-              enable = true;
-            };
-          };
-        };
-        getty = {
-          greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
-        };
-      };
-      environment = {
-        systemPackages = with pkgs; [
-          nyancat
-        ];
-      };
-      netboot = {
-        squashfsCompression = "gzip -Xcompression-level 1";
-      };
-      networking = {
-        hostName = "xnode";
-      };
-      users = {
-        users = {
-          xnode = {
-            isNormalUser = true;
-            password = "xnode";
-            extraGroups = [ "wheel" ];
-          };
-        };
-      };
-    };
-  };
+  kexec = import ./xnode-common.nix;
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/systems/netboot.nix b/systems/netboot.nix
index 238b4df05905..5caf860fff2e 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -1,97 +1,9 @@
 { inputs, ... }@flakeContext:
 let
-  pkgs = inputs.nixpkgs;
-  netboot = { config, lib, pkgs, ... }: {
-    imports = [
-      ../repo/modules/services/openmesh/xnode/admin.nix
-    ];
-    config = {
-      nix.settings.experimental-features = [ "nix-command" "flakes" ];
-      nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
-      documentation = {
-        nixos = {
-          enable = false;
-        };
-        doc = {
-          enable = false;
-        };
-      };
-      services = {
-        openmesh = {
-          xnode = {
-            admin = {
-              enable = true;
-              remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
-            };
-          };
-        };
-        getty = {
-          autologinUser = lib.mkForce "xnode";
-          greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
-        };
-      };
-      environment = {
-        systemPackages = with pkgs; [
-          nyancat
-        ];
-      };
-      netboot = {
-        squashfsCompression = "gzip -Xcompression-level 1";
-      };
-      boot = {
-        postBootCommands = ''
-                            cat > /etc/nixos/configuration.nix <<ENDFILE
-                            {config, lib, pkgs, ...}:{
-                              imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/config.nix) /var/lib/openmesh-xnode-admin/config.nix ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/xnodeos) /var/lib/openmesh-xnode-admin/xnodeos/repo/modules/services/openmesh/xnode/admin.nix ;
-                              config = {
-                                nix.settings.experimental-features = [ "nix-command" "flakes" ];
-                                nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
-                                boot.loader.grub.enable=false;
-                                nixpkgs.config.allowUnfree = true;
-                                services.openmesh.xnode.admin = {
-                                  enable = true;
-                                  remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
-                                };
-                                users.users = {
-                                  "xnode" = {
-                                    isNormalUser = true;
-                                    password = "xnode";
-                                    extraGroups = [ "wheel" ];
-                                  };
-                                };
-                              };
-                            }
-                            ENDFILE
-
-                            cat > /etc/nixos/hardware-configuration.nix <<ENDFILE
-                            {config, lib, pkgs, modulesPath, ...}: {
-                              fileSystems = {
-                                "/" = {
-                                  device = "none";
-                                  fsType = "tmpfs";
-                                };
-                              };
-
-                              networking.useDHCP = lib.mkForce true;
-                              nixpkgs.hostPlatform=lib.mkDefault "x86_64-linux";
-                            }
-                            ENDFILE
-                          '';
-      };
-      networking = {
-        hostName = "xnode";
-      };
-      users = {
-        users = {
-          xnode = {
-            isNormalUser = true;
-            password = "xnode";
-            extraGroups = [ "wheel" ];
-          };
-        };
-      };
-    };
+  config.netboot = {
+    squashfsCompression = "gzip -Xcompression-level 1";
   };
+  netboot = import ./xnode-common.nix;
 in
 inputs.nixos-generators.nixosGenerate {
   system = "x86_64-linux";
diff --git a/systems/xnode-common.nix b/systems/xnode-common.nix
new file mode 100644
index 000000000000..e7b5183af1fd
--- /dev/null
+++ b/systems/xnode-common.nix
@@ -0,0 +1,88 @@
+{ config, lib, pkgs, ... }: {
+    imports = [
+      ../repo/modules/services/openmesh/xnode/admin.nix
+    ];
+    config = {
+      nix.settings.experimental-features = [ "nix-command" "flakes" ];
+      nix.settings.trusted-users = [ "root" "xnode" "openmesh-xnode-admin" ];
+      documentation = {
+        nixos = {
+          enable = false;
+        };
+        doc = {
+          enable = false;
+        };
+      };
+      services = {
+        openmesh = {
+          xnode = {
+            admin = {
+              enable = true;
+              remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
+            };
+          };
+        };
+        getty = {
+          autologinUser = lib.mkForce "xnode";
+          greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
+        };
+      };
+      environment = {
+        systemPackages = with pkgs; [
+          nyancat
+        ];
+      };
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
+      networking = {
+        hostName = "xnode";
+      };
+      users = {
+        users = {
+          xnode = {
+            isNormalUser = true;
+            password = "xnode";
+            extraGroups = [ "wheel" ];
+          };
+        };
+      };
+    };
+  }
