From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] xnode admin debugging and revision update
Date: Mon, 05 Aug 2024 04:07:11 +0000
Message-ID: <332392.patch.ef46c968504f@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/ef46c968504feb00ae81c2dfc421f400e9b1186a
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                                      | 8 ++++----
 repo/modules/services/openmesh/xnode/admin.nix | 6 +++---
 repo/pkgs/openmesh/xnode/admin/default.nix     | 4 ++--
 systems/custom-formats/netboot.nix             | 7 +++++--
 systems/netboot.nix                            | 4 +++-
 5 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/README.md b/README.md
index 6fad9d97e434..a8892d382e8d 100644
--- a/README.md
+++ b/README.md
@@ -10,10 +10,10 @@ You must have the nix package installed for this build to work.
 
 ## testing netboot
 ```
-$ make clean netboot
-$ cd result
-$ python3 -m http.server&
-$ qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
+make clean netboot
+cd result
+python3 -m http.server&
+qemu-system-x86_64 -enable-kvm -m 2G -cpu core2duo -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
 ```
 
 ### FEATURE: SSH-Keys
diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 6c78b1674a9d..87e314b57446 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -14,7 +14,7 @@ in
 
     stateDir = mkOption {
       type = types.str;
-      default = "/var/lib/openmesh-xnode-admin/default.nix";
+      default = "/var/lib/openmesh-xnode-admin";
       description = "State storage directory.";
     };
 
@@ -32,7 +32,7 @@ in
 
     remoteDir = mkOption {
       type = types.str;
-      default = "https://openmesh.network/xnodes/functions";
+      default = "https://dpl-backend-staging.up.railway.app/xnodes/functions";
       description = "The remote repository to pull down a configuration from.";
     };
 
@@ -41,7 +41,6 @@ in
       default = 0;
       description = "Number of seconds between fetching for changes to configuration.";
     };
-    # Todo: UUID + PSK implementation
   };
 
   config = lib.mkIf cfg.enable {
@@ -57,6 +56,7 @@ in
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
+        StateDirectoryMode = "0755";
         RuntimeDirectory = "openmesh-xnode-admin";
         RuntimeDirectoryMode = "0755";
         PrivateTmp = true;
diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
index 60590fcdcf61..cab4fdfbfedb 100644
--- a/repo/pkgs/openmesh/xnode/admin/default.nix
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -8,8 +8,8 @@ pkgs.python3Packages.buildPythonPackage rec {
   src = pkgs.fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "568ca78e3881f1b2af988b6846ab59f316f2e731";
-    sha256 = "e/GVoWFKEp54gZNkllAf7Q9rBogJ0bSa3aT62pelutw=";
+    rev = "2f44a5dea3323903e96519e013fe9022a7d449e8";
+    sha256 = "17hm66dk9bkx4267i5ilysn83r36ha0lllnf48zgcws7mxzhd6z6";
   };
 
   nativeBuildInputs = [
diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
index 352407e1631d..78e96afa2daa 100644
--- a/systems/custom-formats/netboot.nix
+++ b/systems/custom-formats/netboot.nix
@@ -14,14 +14,17 @@
 
       nuke-refs $out/kernel
     '';
-
+    xnode_version = "0";
+    xnode_uuid = "303a03f7-0619-4bd2-85b7-a56c7e12c4b6"; # XU Controller inserts these already
+    xnode_access_token = "TEEH0Km2gOEppGnArOeqir776lr3F7GisdjRMeQ0YoX4rcmuilV3e5vaPFCM8JFn";
     ipxe_script = pkgs.writeTextFile {
       executable = false;
       name = "ipxe";
+
       text = ''
         #!ipxe
         # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
-        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}
+        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} XNODE_VERSION=${xnode_version} XNODE_UUID=${xnode_uuid} XNODE_ACCESS_TOKEN=${xnode_access_token}
         initrd http://127.0.0.1:8000/initrd
         boot
       '';
diff --git a/systems/netboot.nix b/systems/netboot.nix
index 6e0214f07b3c..67138d85cefa 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -24,6 +24,7 @@ let
         };
         getty = {
           greetingLine = ''<<< Welcome to Openmesh XnodeOS ${config.system.nixos.label} (\m) - \l >>>'';
+          autologinUser = lib.mkForce "xnode";
         };
       };
       environment = {
@@ -35,7 +36,8 @@ let
         squashfsCompression = "gzip -Xcompression-level 1";
       };
       boot = {
-        postBootCommands = ''nixos-generate-config && echo '{config,lib,pkgs,...}:{imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists ./local-configuration.nix) ./local-configuration.nix; boot.loader.grub.enable=false;}' > /etc/nixos/configuration.nix'';
+        postBootCommands = ''nixos-generate-config; echo '{config,lib,pkgs,...}:{imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /home/xnode/config.nix) /home/xnode/config.nix; boot.loader.grub.enable=false;}' > /etc/nixos/configuration.nix'';
+        # Fixme: Hardcoded import location /var/lib/openmesh-xnode-admin/config.nix
       };
       networking = {
         hostName = "xnode";
