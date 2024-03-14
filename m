From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lib/make-disk-image.nix: fix to reserve correct number of inodes
Date: Thu, 14 Mar 2024 13:01:30 +0000
Message-ID: <295874.patch.00e9b731ba5a@nixpkgs.nixlore.dev>
In-Reply-To: <295874@nixpkgs.nixlore.dev>
References: <295874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295874/commits/00e9b731ba5a122e95cf89997f0f9d9e12d8bbc3
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..699d6695ccaf 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -580,6 +580,9 @@ let
           # Then increase the required space to account for the reserved blocks.
           fudge=$(compute_fudge $diskUsage)
           requiredFilesystemSpace=$(( diskUsage + fudge ))
+          # Similarly, increase the required inodes count.
+          fudgeInodes=$(compute_fudge $numInodes)
+          requiredInodes=$(( numInodes + fudgeInodes ))
 
           # Round up to the nearest block size.
           # This ensures whole $blockSize bytes block sizes in the filesystem
@@ -597,7 +600,9 @@ let
 
           printf "Automatic disk size...\n"
           printf "  Closure space use: %d bytes\n" $diskUsage
-          printf "  fudge: %d bytes\n" $fudge
+          printf "  Closure inodes use: %d\n" $requiredInodes
+          printf "  fudge (space): %d bytes\n" $fudge
+          printf "  fudge (inodes): %d\n" $fudgeInodes
           printf "  Filesystem size needed: %d bytes\n" $requiredFilesystemSpace
           printf "  Additional space: %d bytes\n" $additionalSpace
           printf "  Disk image size: %d bytes\n" $diskSize
@@ -616,11 +621,11 @@ let
           # Get start & length of the root partition in sectors to $START and $SECTORS.
           eval $(partx $diskImage -o START,SECTORS --nr ${rootPartition} --pairs)
 
-          mkfs.${fsType} -b ${blockSize} -F -L ${label} $diskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
+          mkfs.${fsType} -b ${blockSize} -N $requiredInodes -F -L ${label} $diskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
         ''
       else
         ''
-          mkfs.${fsType} -b ${blockSize} -F -L ${label} $diskImage
+          mkfs.${fsType} -b ${blockSize} -N $requiredInodes -F -L ${label} $diskImage
         ''
     }
 
