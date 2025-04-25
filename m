From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: deprecate ramMB & use ramMiB in openstack-image-zfs
Date: Fri, 25 Apr 2025 05:05:51 +0000
Message-ID: <401633.patch.819537b43265@nixpkgs.nixlore.dev>
In-Reply-To: <401633@nixpkgs.nixlore.dev>
References: <401633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401633/commits/819537b43265e289fdfb3d734af6f26af25fe6b7
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/openstack/openstack-image-zfs.nix      | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
index 93cb33871f15..3e24fd29fd18 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
@@ -43,12 +43,18 @@ in
   ] ++ (lib.optional copyChannel ../../../modules/installer/cd-dvd/channel.nix);
 
   options.openstackImage = {
-    ramMB = mkOption {
+    ramMiB = mkOption {
       type = types.int;
       default = (3 * 1024);
       description = "RAM allocation for build VM";
     };
 
+    ramMB = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      description = "Deprecated. Use `ramMiB` instead.";
+    };
+
     format = mkOption {
       type = types.enum [
         "raw"
@@ -100,9 +106,9 @@ in
 
       includeChannel = copyChannel;
 
-      bootSize = 1000; # MiB
-      memSize = cfg.ramMB; # MiB
-      rootSize = config.virtualisation.diskSize; # MiB
+      bootSize = 1000;
+      memSize = cfg.ramMB or cfg.ramMiB;
+      rootSize = config.virtualisation.diskSize;
       rootPoolProperties = {
         ashift = 12;
         autoexpand = "on";
