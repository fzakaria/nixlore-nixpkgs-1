From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: replace amazonImage with amazonConfig
Date: Tue, 29 Apr 2025 10:36:25 +0000
Message-ID: <402794.patch.c5346ab03fc4@nixpkgs.nixlore.dev>
In-Reply-To: <402794@nixpkgs.nixlore.dev>
References: <402794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402794/commits/c5346ab03fc4a15126f82550dcf7d9b7f893a5d7
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that we're building the AMIs in https://github.com/NixOS/amis now
it's wasteful to store the entire disk image in the cache. We keep
building the config that goes *into* the image though so that we can
block the channel on regressions.
---
 nixos/release.nix | 29 ++++++-----------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index b7b550fb4721..1cd490fa12c0 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -303,12 +303,13 @@ rec {
     )
   );
 
-  # A disk image that can be imported to Amazon EC2 and registered as an AMI
-  amazonImage = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (
+  # The config for A disk image that can be imported to Amazon EC2 and registered as an AMI
+  # We do not actually build the AMI, but just the config that goes into the AMI.
+  # make-disk-image is already tested in other places.
+  # actual AMI build happens in https://github.com/NixOS/amis
+  amazonConfig = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (
     system:
-
     with import ./.. { inherit system; };
-
     hydraJob (
       (import lib/eval-config.nix {
         inherit system;
@@ -317,26 +318,8 @@ rec {
           versionModule
           ./maintainers/scripts/ec2/amazon-image.nix
         ];
-      }).config.system.build.amazonImage
+      }).config.system.build.toplevel
     )
-
-  );
-  amazonImageZfs = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (
-    system:
-
-    with import ./.. { inherit system; };
-
-    hydraJob (
-      (import lib/eval-config.nix {
-        inherit system;
-        modules = [
-          configuration
-          versionModule
-          ./maintainers/scripts/ec2/amazon-image-zfs.nix
-        ];
-      }).config.system.build.amazonImage
-    )
-
   );
 
   # An image that can be imported into incus and used for container creation
