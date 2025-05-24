From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system.build.images.kexec: unbreak
Date: Sat, 24 May 2025 13:14:52 +0000
Message-ID: <410511.patch.aa7b16a418aa@nixpkgs.nixlore.dev>
In-Reply-To: <410511@nixpkgs.nixlore.dev>
References: <410511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410511/commits/aa7b16a418aa0c379cd2d303bf64c34ef018fab9
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the kexecTarball output, so that:
- it contains a kernel
- in contains an initrd
- does not contain a /nix/store (the store is already contained in the initrd)
---
 nixos/modules/installer/netboot/netboot.nix | 36 ++++++++++-----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 4da2c2c82cbb..7d7beae5f19d 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -115,7 +115,7 @@ with lib;
       boot
     '';
 
-    # A script invoking kexec on ./bzImage and ./initrd.gz.
+    # A script invoking kexec on ./kernel and ./initrd.
     # Usually used through system.build.kexecTree, but exposed here for composability.
     system.build.kexecScript = pkgs.writeScript "kexec-boot" ''
       #!/usr/bin/env bash
@@ -124,20 +124,20 @@ with lib;
         exit 1
       fi
       SCRIPT_DIR=$( cd -- "$( dirname -- "''${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
-      kexec --load ''${SCRIPT_DIR}/bzImage \
-        --initrd=''${SCRIPT_DIR}/initrd.gz \
+      kexec --load ''${SCRIPT_DIR}/kernel \
+        --initrd=''${SCRIPT_DIR}/initrd \
         --command-line "init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}"
       kexec -e
     '';
 
-    # A tree containing initrd.gz, bzImage and a kexec-boot script.
+    # A tree containing initrd, kernel and a kexec-boot script.
     system.build.kexecTree = pkgs.linkFarm "kexec-tree" [
       {
-        name = "initrd.gz";
+        name = "initrd";
         path = "${config.system.build.netbootRamdisk}/initrd";
       }
       {
-        name = "bzImage";
+        name = "kernel";
         path = "${config.system.build.kernel}/${config.system.boot.loader.kernelFile}";
       }
       {
@@ -146,22 +146,22 @@ with lib;
       }
     ];
 
-    image.extension = "tar.xz";
+    image.extension = "tar";
     image.filePath = "tarball/${config.image.fileName}";
     system.nixos.tags = [ "kexec" ];
     system.build.image = config.system.build.kexecTarball;
     system.build.kexecTarball =
-      pkgs.callPackage "${toString modulesPath}/../lib/make-system-tarball.nix"
-        {
-          fileName = config.image.baseName;
-          storeContents = [
-            {
-              object = config.system.build.kexecScript;
-              symlink = "/kexec_nixos";
-            }
-          ];
-          contents = [ ];
-        };
+      # No need to use compression here. All contents are already compressed
+      pkgs.runCommand "nixos-kexec-tarball" { } ''
+        mkdir contents
+        cd contents
+        cp ${config.system.build.netbootRamdisk}/initrd ./initrd
+        cp ${config.system.build.kernel}/${config.system.boot.loader.kernelFile} ./kernel
+        cp ${config.system.build.kexecScript} ./kexec-boot
+        mkdir -p $(dirname "$out/${config.image.filePath}")
+        tar --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner -c . \
+          -f $out/${config.image.filePath}
+      '';
 
     boot.loader.timeout = 10;
 
