From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lib/make-disk-image.nix: fix usage of `requiredInodes` if `diskSize` was not `auto`
Date: Thu, 14 Mar 2024 13:01:31 +0000
Message-ID: <295874.patch.87b1f1a103eb@nixpkgs.nixlore.dev>
In-Reply-To: <295874@nixpkgs.nixlore.dev>
References: <295874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295874/commits/87b1f1a103ebcff53d0051776efd3c8df2d8fbcf
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As remarked and subsequently fixed by @chessai in https://github.com/NixOS/nixpkgs/issues/295874#issuecomment-4025136825:
- the issue with too few inodes can also appear if `diskSize` is set to a fixed value (instead of `auto`) and
- the `requriedInodes` was used without being defined if `diskSize` was not set to `auto`.
This fixes those issues.

Co-authored-by: chessai <chessai@arista.com>
---
 nixos/lib/make-disk-image.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 699d6695ccaf..301a5d8d2e48 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -530,6 +530,12 @@ let
     bootSize=$(round_to_nearest $(numfmt --from=iec '${bootSize}') $mebibyte)
     bootSizeMiB=$(( bootSize / 1024 / 1024 ))MiB
 
+    # Inodes number required for automatic space calculation + setting via mkfs -N
+    numInodes=$(find . | wc -l)
+    # Add fudge factor for inodes (reuse the fudge factor used for $diskUsage)
+    fudgeInodes=$(compute_fudge $numInodes)
+    requiredInodes=$(( numInodes + fudgeInodes ))
+
     ${
       if diskSize == "auto" then
         ''
@@ -573,16 +579,11 @@ let
 
           # Compute required space in filesystem blocks
           diskUsage=$(find . ! -type d -print0 | du --files0-from=- --apparent-size --count-links --block-size "${blockSize}" | cut -f1 | sum_lines)
-          # Each inode takes space!
-          numInodes=$(find . | wc -l)
           # Convert to bytes, inodes take two blocks each!
           diskUsage=$(( (diskUsage + 2 * numInodes) * ${blockSize} ))
           # Then increase the required space to account for the reserved blocks.
           fudge=$(compute_fudge $diskUsage)
           requiredFilesystemSpace=$(( diskUsage + fudge ))
-          # Similarly, increase the required inodes count.
-          fudgeInodes=$(compute_fudge $numInodes)
-          requiredInodes=$(( numInodes + fudgeInodes ))
 
           # Round up to the nearest block size.
           # This ensures whole $blockSize bytes block sizes in the filesystem
@@ -600,16 +601,21 @@ let
 
           printf "Automatic disk size...\n"
           printf "  Closure space use: %d bytes\n" $diskUsage
-          printf "  Closure inodes use: %d\n" $requiredInodes
+          printf "  Closure inodes use: %d\n" $numInodes
           printf "  fudge (space): %d bytes\n" $fudge
           printf "  fudge (inodes): %d\n" $fudgeInodes
           printf "  Filesystem size needed: %d bytes\n" $requiredFilesystemSpace
+          printf "  Inodes number needed: %d\n" $requiredInodes
           printf "  Additional space: %d bytes\n" $additionalSpace
           printf "  Disk image size: %d bytes\n" $diskSize
         ''
       else
         ''
           truncate -s ${toString diskSize}M $diskImage
+          printf "Fixed disk size: %dM\n" ${toString diskSize}
+          printf "  Closure inodes use: %d\n" $numInodes
+          printf "  fudge (inodes): %d\n" $fudgeInodes
+          printf "  Inodes number needed: %d\n" $requiredInodes
         ''
     }
 
