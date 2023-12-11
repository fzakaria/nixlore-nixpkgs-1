From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/41] nixos/iso-image: use systemd stage 1 (WIP)
Date: Mon, 11 Dec 2023 15:09:41 +0000
Message-ID: <273567.patch.a84d7fa2204d@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/a84d7fa2204d6489bc2f87f0da9df93aede5c319
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mkdir-rw-store service is copied from #270611.

This needs to tested thoroughly (and maybe made optional? Though I'd
prefer not to) before it can be merged.

Co-Authored-By: Astro <astro@spaceboyz.net>
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 55 +++++++++++++++-----
 1 file changed, 42 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index cca54b3e2ae8..afb803b1c89a 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -7,6 +7,7 @@
 with lib;
 
 let
+  sysroot = "/sysroot";
   /**
    * Given a list of `options`, concats the result of mapping each options
    * to a menuentry for use in grub.
@@ -829,11 +830,9 @@ in
         options = [ "mode=0755" ];
       };
 
-    # Note that /dev/root is a symlink to the actual root device
-    # specified on the kernel command line, created in the stage 1
-    # init script.
     "/iso" = mkImageMediaOverride
-      { device = "/dev/root";
+      { label = config.isoImage.volumeID;
+        fsType = "auto";
         neededForBoot = true;
         noCheck = true;
       };
@@ -842,7 +841,7 @@ in
     # image) to make this a live CD.
     "/nix/.ro-store" = mkImageMediaOverride
       { fsType = "squashfs";
-        device = "/iso/nix-store.squashfs";
+        device = "${sysroot}/iso/nix-store.squashfs";
         options = [ "loop" ];
         neededForBoot = true;
       };
@@ -857,14 +856,14 @@ in
       { fsType = "overlay";
         device = "overlay";
         options = [
-          "lowerdir=/nix/.ro-store"
-          "upperdir=/nix/.rw-store/store"
-          "workdir=/nix/.rw-store/work"
+          "lowerdir=${sysroot}/nix/.ro-store"
+          "upperdir=${sysroot}/nix/.rw-store/store"
+          "workdir=${sysroot}/nix/.rw-store/work"
         ];
         depends = [
-          "/nix/.ro-store"
-          "/nix/.rw-store/store"
-          "/nix/.rw-store/work"
+          "${sysroot}/nix/.ro-store"
+          "${sysroot}/nix/.rw-store/store"
+          "${sysroot}/nix/.rw-store/work"
         ];
       };
   };
@@ -905,8 +904,10 @@ in
     # UUID of the USB stick.  It would be nicer to write
     # `root=/dev/disk/by-label/...' here, but UNetbootin doesn't
     # recognise that.
+
+    # TODO: restore this label, at least when not secure-booting
     boot.kernelParams =
-      [ "root=LABEL=${config.isoImage.volumeID}"
+      [ #"root=LABEL=${config.isoImage.volumeID}"
         "boot.shell_on_fail"
       ];
 
@@ -914,7 +915,7 @@ in
 
     boot.initrd.availableKernelModules = [ "squashfs" "iso9660" "uas" "overlay" ];
 
-    boot.initrd.kernelModules = [ "loop" "overlay" ];
+    boot.initrd.kernelModules = [ "loop" "overlay" "sr_mod" ];
 
     # Closures to be copied to the Nix store on the CD, namely the init
     # script and the top-level system configuration directory.
@@ -1000,6 +1001,34 @@ in
       efiBootImage = "boot/efi.img";
     });
 
+    boot.initrd.systemd.enable = true;
+
+    boot.initrd.systemd.mounts = [
+      {
+        where = "/sysroot";
+        what = "tmpfs";
+        mountConfig = {
+          Type = "tmpfs";
+          Options = ["mode=0755"];
+        };
+      }
+    ];
+    # overlayfs requires the mutable directories, but
+    # won't create them by itself.
+    boot.initrd.systemd.services.mkdir-rw-store = {
+      description = "Store Overlay Mutable Directories";
+      wantedBy = [ "sysroot-nix-store.mount" ];
+      before = [ "sysroot-nix-store.mount" ];
+      unitConfig.RequiresMountsFor = "/sysroot/nix/.rw-store";
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      script = ''
+        mkdir -p /sysroot/nix/.rw-store/{work,store}
+      '';
+    };
+
     boot.postBootCommands =
       ''
         # After booting, register the contents of the Nix store on the
