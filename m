From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] Ensure basic hardware configuration is done, also ensure permissions work for admin console
Date: Mon, 05 Aug 2024 04:07:13 +0000
Message-ID: <332392.patch.703d25059052@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/703d25059052ae3588c368b55f8b042b16c36ff0
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/modules/services/openmesh/xnode/admin.nix | 8 ++++----
 systems/custom-formats/netboot.nix             | 2 +-
 systems/netboot.nix                            | 5 ++---
 3 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 87e314b57446..93c082767523 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -49,16 +49,17 @@ in
     systemd.services.openmesh-xnode-admin = {
       description = "Openmesh Xnode Administration and Configuration Subsystem Daemon";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
 
       serviceConfig = {
         ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir}/${cfg.localStateFilename} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
-        StateDirectoryMode = "0755";
+        StateDirectoryMode = "0775";
         RuntimeDirectory = "openmesh-xnode-admin";
-        RuntimeDirectoryMode = "0755";
+        RuntimeDirectoryMode = "0775";
         PrivateTmp = true;
         DynamicUser = true;
         DevicePolicy = "closed";
@@ -73,7 +74,6 @@ in
         RestrictNamespaces = true;
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
-        UMask = "0077";
       };
     };
 
diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
index 78e96afa2daa..a349e8a57757 100644
--- a/systems/custom-formats/netboot.nix
+++ b/systems/custom-formats/netboot.nix
@@ -24,7 +24,7 @@
       text = ''
         #!ipxe
         # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
-        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} XNODE_VERSION=${xnode_version} XNODE_UUID=${xnode_uuid} XNODE_ACCESS_TOKEN=${xnode_access_token}
+        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} -- XNODE_VERSION=${xnode_version} XNODE_UUID=${xnode_uuid} XNODE_ACCESS_TOKEN=${xnode_access_token}
         initrd http://127.0.0.1:8000/initrd
         boot
       '';
diff --git a/systems/netboot.nix b/systems/netboot.nix
index 67138d85cefa..fdec1f0a03f6 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -5,6 +5,7 @@ let
       ../repo/modules/services/openmesh/xnode/admin.nix
     ];
     config = {
+      nix.settings.experimental-features = [ "nix-command" "flakes" ];
       documentation = {
         nixos = {
           enable = false;
@@ -24,7 +25,6 @@ let
         };
         getty = {
           greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
-          autologinUser = lib.mkForce "xnode";
         };
       };
       environment = {
@@ -36,8 +36,7 @@ let
         squashfsCompression = "gzip -Xcompression-level 1";
       };
       boot = {
-        postBootCommands = ''nixos-generate-config; echo '{config,lib,pkgs,...}:{imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /home/xnode/config.nix) /home/xnode/config.nix; boot.loader.grub.enable=false;}' > /etc/nixos/configuration.nix'';
-        # Fixme: Hardcoded import location /var/lib/openmesh-xnode-admin/config.nix
+        postBootCommands = ''echo '{config,lib,pkgs,...}:{imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/config.nix) /var/lib/openmesh-xnode-admin/config.nix; boot.loader.grub.enable=false;}' > /etc/nixos/configuration.nix && echo '{config,lib,pkgs,modulesPath,...}:{fileSystems."/"={device="tmpfs";fsType="tmpfs";};nixpkgs.hostPlatform=lib.mkDefault "x86_64-linux";}' > /etc/nixos/hardware-configuration.nix'';
       };
       networking = {
         hostName = "xnode";
