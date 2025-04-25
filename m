From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] docs: remove additional commented lines
Date: Fri, 25 Apr 2025 05:05:50 +0000
Message-ID: <401633.patch.a4ac05c62859@nixpkgs.nixlore.dev>
In-Reply-To: <401633@nixpkgs.nixlore.dev>
References: <401633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401633/commits/a4ac05c6285970311dfeb99b068ff0bca1daf4f0
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-image.nix              | 4 ++--
 nixos/maintainers/scripts/openstack/openstack-image-zfs.nix | 2 +-
 nixos/modules/virtualisation/hyperv-image.nix               | 2 +-
 nixos/modules/virtualisation/oci-image.nix                  | 2 +-
 nixos/modules/virtualisation/virtualbox-image.nix           | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 8f853149411f..f28c001edb0f 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -83,7 +83,7 @@ in
 
   # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
   # to avoid breaking existing configs using that.
-  config.virtualisation.diskSize = lib.mkOverride 1490 (3 * 1024); # MiB
+  config.virtualisation.diskSize = lib.mkOverride 1490 (3 * 1024);
   config.virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
 
   config.system.nixos.tags = [ "amazon" ];
@@ -119,7 +119,7 @@ in
 
         bootSize = 1000; # 1000 MiB is the minimum EBS volume
 
-        rootSize = config.virtualisation.diskSize; # MiB
+        rootSize = config.virtualisation.diskSize;
         rootPoolProperties = {
           ashift = 12;
           autoexpand = "on";
diff --git a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
index 1c720dec8ea8..93cb33871f15 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
@@ -76,7 +76,7 @@ in
 
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024); # MiB
+    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024);
     virtualisation.diskSizeAutoSupported = false;
 
     image.extension = cfg.format;
diff --git a/nixos/modules/virtualisation/hyperv-image.nix b/nixos/modules/virtualisation/hyperv-image.nix
index ab0381c88804..f292a60d71cd 100644
--- a/nixos/modules/virtualisation/hyperv-image.nix
+++ b/nixos/modules/virtualisation/hyperv-image.nix
@@ -55,7 +55,7 @@ in
   config = {
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024); # MiB
+    virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
 
     system.nixos.tags = [ "hyperv" ];
     image.extension = "vhdx";
diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
index 14e76689a1a5..1856b16f3d17 100644
--- a/nixos/modules/virtualisation/oci-image.nix
+++ b/nixos/modules/virtualisation/oci-image.nix
@@ -17,7 +17,7 @@ in
   config = {
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024); # MiB
+    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024);
     virtualisation.diskSizeAutoSupported = false;
 
     system.nixos.tags = [ "oci" ];
diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 646bad6a7836..17dfa17cfbbb 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -193,7 +193,7 @@ in
   config = {
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (50 * 1024); # MiB
+    virtualisation.diskSize = lib.mkOverride 1490 (50 * 1024);
 
     virtualbox.params = lib.mkMerge [
       (lib.mapAttrs (name: lib.mkDefault) {
