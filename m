From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/44] Enable dot file globbing
Date: Tue, 10 Dec 2024 14:18:10 +0000
Message-ID: <363935.patch.b86a2785cc50@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/b86a2785cc5028c121f5384247cbef7d3e9109ab
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 6c1d1fa207b8..335af6134fb1 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -400,9 +400,6 @@ let format' = format; in let
     for ((i = 0; i < ''${#targets_[@]}; i++)); do
       source="''${sources_[$i]}"
       target="''${targets_[$i]}"
-      echo "source $source"
-      echo "target $root/$target" 
-      echo "--"
       mode="''${modes_[$i]}"
 
       if [ -n "$mode" ]; then
@@ -448,7 +445,7 @@ let format' = format; in let
       --system ${config.system.build.toplevel} \
       ${if copyChannel then "--channel ${channelSources}" else "--no-channel-copy"} \
       --substituters ""
-
+    
     ${lib.optionalString (additionalPaths' != []) ''
       nix --extra-experimental-features nix-command copy --to $root --no-check-sigs ${lib.concatStringsSep " " additionalPaths'}
     ''}
@@ -520,6 +517,7 @@ let format' = format; in let
     ''}
 
     echo "copying staging root to image..."
+    shopt -s dotglob
     cptofs -p ${lib.optionalString (partitionTableType != "none") "-P ${rootPartition}"} \
            -t ${fsType} \
            -i $diskImage \
@@ -593,7 +591,7 @@ let format' = format; in let
       mount -t tmpfs -o "mode=755" none $mountPoint/run
       mkdir $mountPoint/run/current-system
       ln -s ${config.system.build.etc}/etc $mountPoint/run/current-system/etc
-      
+
       # Create the ESP and mount it. Unlike e2fsprogs, mkfs.vfat doesn't support an
       # '-E offset=X' option, so we can't do this outside the VM.
       ${lib.optionalString (partitionTableType == "efi" || partitionTableType == "hybrid") ''
