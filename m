From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudstack: add to image/images
Date: Mon, 14 Apr 2025 12:06:15 +0000
Message-ID: <398556.patch.d7e76ed0a24a@nixpkgs.nixlore.dev>
In-Reply-To: <398556@nixpkgs.nixlore.dev>
References: <398556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398556/commits/d7e76ed0a24ab5284ab30e24d04ba0028c402031
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an oversight in https://github.com/NixOS/nixpkgs/pull/347275,
so it's currently missing from the variants listed in nixos-rebuild build-image
---
 .../scripts/cloudstack/cloudstack-image.nix           | 11 ++++++++++-
 nixos/modules/image/images.nix                        |  1 +
 nixos/modules/virtualisation/cloudstack-config.nix    |  3 ++-
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix b/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix
index 724c220abaf8..4b966bd431ef 100644
--- a/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix
+++ b/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix
@@ -8,10 +8,19 @@
 }:
 
 {
-  imports = [ ../../../modules/virtualisation/cloudstack-config.nix ];
+  imports = [
 
+    ../../../modules/virtualisation/cloudstack-config.nix
+    ../../../modules/image/file-options.nix
+  ];
+
+  system.nixos.tags = [ "cloudstack" ];
+  image.extension = "qcow2";
+  system.build.image = config.system.build.cloudstackImage;
   system.build.cloudstackImage = import ../../../lib/make-disk-image.nix {
     inherit lib config pkgs;
+    inherit (config.virtualisation) diskSize;
+    baseName = config.image.baseName;
     format = "qcow2";
     configFile = pkgs.writeText "configuration.nix" ''
       {
diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index f3cdde327d36..b0f86ed5c455 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -11,6 +11,7 @@ let
   imageModules = {
     amazon = ../../maintainers/scripts/ec2/amazon-image.nix;
     azure = ../virtualisation/azure-image.nix;
+    cloudstack = ../../maintainers/scripts/cloudstack/cloudstack-image.nix;
     digital-ocean = ../virtualisation/digital-ocean-image.nix;
     google-compute = ../virtualisation/google-compute-image.nix;
     hyperv = ../virtualisation/hyperv-image.nix;
diff --git a/nixos/modules/virtualisation/cloudstack-config.nix b/nixos/modules/virtualisation/cloudstack-config.nix
index 7df3c9c613b4..bb08b68a8d39 100644
--- a/nixos/modules/virtualisation/cloudstack-config.nix
+++ b/nixos/modules/virtualisation/cloudstack-config.nix
@@ -8,9 +8,10 @@ with lib;
   ];
 
   config = {
-    fileSystems."/" = {
+    fileSystems."/" = lib.mkImageMediaOverride {
       device = "/dev/disk/by-label/nixos";
       autoResize = true;
+      fsType = "ext4";
     };
 
     boot.growPartition = true;
