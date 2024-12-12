From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] remove vm related stuff
Date: Thu, 12 Dec 2024 08:39:43 +0000
Message-ID: <364509.patch.f2c8f9eb657b@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509/commits/f2c8f9eb657bfa6578e3c2f1cf95bfac775df37d
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix             | 36 +++++++----------------
 pkgs/build-support/rust/hooks/default.nix |  2 +-
 pkgs/build-support/vm/default.nix         | 26 ++--------------
 3 files changed, 14 insertions(+), 50 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 08b142af7cdc..5efa4e51dc06 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -327,10 +327,9 @@ let format' = format; in let
       nixos-enter
       nix
       systemdMinimal
-      coreutils
-      findutils
     ]
-    ++ lib.optional deterministic gptfdisk);
+    ++ lib.optional deterministic gptfdisk
+    ++ stdenv.initialPath);
 
   # I'm preserving the line below because I'm going to search for it across nixpkgs to consolidate
   # image building logic. The comment right below this now appears in 4 different places in nixpkgs :)
@@ -516,7 +515,6 @@ let format' = format; in let
     ''}
 
     echo "copying staging root to image..."
-    shopt -s dotglob
     cptofs -p ${lib.optionalString (partitionTableType != "none") "-P ${rootPartition}"} \
            -t ${fsType} \
            -i $diskImage \
@@ -544,15 +542,8 @@ let format' = format; in let
     echo "file ${format}-image $out/${filename}" >> $out/nix-support/hydra-build-products
   '';
 
-  buildSystem = pkgs.stdenv.buildPlatform.system;
-  hostSystem = pkgs.stdenv.hostPlatform.system;
-  crossPkgs = if (hostSystem != buildSystem) then
-      import ../.. /*nixpkgs*/ { system = hostSystem; }
-    else
-      pkgs;
-
   buildImage = pkgs.vmTools.runInLinuxVM (
-    crossPkgs.runCommand name {
+    pkgs.runCommand name {
       preVM = prepareImage + lib.optionalString touchEFIVars createEFIVars;
       buildInputs = with pkgs; [ util-linux e2fsprogs dosfstools ];
       postVM = moveOrConvertImage + createHydraBuildProducts + postVM;
@@ -585,34 +576,29 @@ let format' = format; in let
       mkdir $mountPoint
       mount $rootDisk $mountPoint
 
-      mkdir $mountPoint/run
-      mount -t tmpfs -o "mode=755" none $mountPoint/run
-      mkdir $mountPoint/run/current-system
-      ln -s ${config.system.build.etc}/etc $mountPoint/run/current-system/etc
-
       # Create the ESP and mount it. Unlike e2fsprogs, mkfs.vfat doesn't support an
       # '-E offset=X' option, so we can't do this outside the VM.
       ${lib.optionalString (partitionTableType == "efi" || partitionTableType == "hybrid") ''
-        mkdir -p $mountPoint/boot
+        mkdir -p /mnt/boot
         mkfs.vfat -n ESP /dev/vda1
-        mount /dev/vda1 $mountPoint/boot
+        mount /dev/vda1 /mnt/boot
 
         ${lib.optionalString touchEFIVars "mount -t efivarfs efivarfs /sys/firmware/efi/efivars"}
       ''}
       ${lib.optionalString (partitionTableType == "efixbootldr") ''
-        mkdir -p $mountPoint/{boot,efi}
+        mkdir -p /mnt/{boot,efi}
         mkfs.vfat -n ESP /dev/vda1
         mkfs.vfat -n BOOT /dev/vda2
-        mount /dev/vda1 $mountPoint/efi
-        mount /dev/vda2 $mountPoint/boot
+        mount /dev/vda1 /mnt/efi
+        mount /dev/vda2 /mnt/boot
 
         ${lib.optionalString touchEFIVars "mount -t efivarfs efivarfs /sys/firmware/efi/efivars"}
       ''}
 
       # Install a configuration.nix
-      mkdir -p $mountPoint/etc/nixos
+      mkdir -p /mnt/etc/nixos
       ${lib.optionalString (configFile != null) ''
-        cp ${configFile} $mountPoint/etc/nixos/configuration.nix
+        cp ${configFile} /mnt/etc/nixos/configuration.nix
       ''}
 
       ${lib.optionalString installBootLoader ''
@@ -653,7 +639,7 @@ let format' = format; in let
         fi
       done
 
-      umount -R $mountPoint
+      umount -R /mnt
 
       # Make sure resize2fs works. Note that resize2fs has stricter criteria for resizing than a normal
       # mount, so the `-c 0` and `-i 0` don't affect it. Setting it to `now` doesn't produce deterministic
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index fd0455796b30..0aebc064e44c 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -91,7 +91,7 @@ in
       ];
       substitutions = {
         inherit (rust.envVars) rustTargetPlatformSpec setEnv;
-        pythonInterpreter = builtins.elemAt (builtins.match "([0-9]+\.[0-9]+)\.*" python3.version) 0;
+        pythonInterpreter = lib.versions.majorMinor pythonOnBuildForHost.version;
       };
     } ./maturin-build-hook.sh) {};
 
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index a6051ba490c6..1f4f8b35b663 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -16,7 +16,7 @@ in
 rec {
   qemu-common = import ../../../nixos/lib/qemu-common.nix { inherit lib pkgs; };
 
-  qemu = buildPackages.qemu;
+  qemu = buildPackages.qemu_kvm;
 
   modulesClosure = pkgs.makeModulesClosure {
     inherit kernel rootModules;
@@ -161,27 +161,6 @@ rec {
     ];
   };
 
- # Switch standard build environment to target host platform
- stage2Stdenv =
-    let
-      buildSystem = pkgs.stdenv.buildPlatform.system;
-      hostSystem = pkgs.stdenv.hostPlatform.system;
-    in  if (buildSystem == hostSystem) then stdenv else
-      let
-        targetArch = if ( hostSystem == "x86_64-linux") then
-        "gnu64" else
-        "aarch64-multiplatform";
-      in
-      pkgs.stdenv.override {
-         buildPlatform = pkgs.stdenv.hostPlatform;
-         cc = null;
-         preHook = "";
-         allowedRequisites = null;
-         initialPath = [pkgs.pkgsCross.${targetArch}.busybox];
-         shell = "${pkgs.pkgsCross.${targetArch}.bash}/bin/bash";
-         extraNativeBuildInputs = [];
-        }
-     ;
 
   stage2Init = writeScript "vm-run-stage2" ''
     #! ${bash}/bin/sh
@@ -199,8 +178,7 @@ rec {
     export PATH=/empty
     cd "$NIX_BUILD_TOP"
 
-    source ${stage2Stdenv}/setup
-    export stdenv=${stage2Stdenv}
+    source $stdenv/setup
 
     if ! test -e /bin/sh; then
       ${coreutils}/bin/mkdir -p /bin
