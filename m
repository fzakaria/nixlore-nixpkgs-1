From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/49] nixos/boot.growPartition: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:12 +0000
Message-ID: <369420.patch.050d27057ff7@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/050d27057ff7171c552eefa938817954f15c4c4d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/grow-partition.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
index f9db7ccd68bc..1533b9e26eb2 100644
--- a/nixos/modules/system/boot/grow-partition.nix
+++ b/nixos/modules/system/boot/grow-partition.nix
@@ -1,26 +1,22 @@
 # This module automatically grows the root partition.
 # This allows an instance to be created with a bigger root filesystem
 # than provided by the machine image.
-
 {
   config,
   lib,
   pkgs,
   ...
 }:
-
-with lib;
-
 {
   imports = [
-    (mkRenamedOptionModule [ "virtualisation" "growPartition" ] [ "boot" "growPartition" ])
+    (lib.mkRenamedOptionModule [ "virtualisation" "growPartition" ] [ "boot" "growPartition" ])
   ];
 
   options = {
-    boot.growPartition = mkEnableOption "growing the root partition on boot";
+    boot.growPartition = lib.mkEnableOption "growing the root partition on boot";
   };
 
-  config = mkIf config.boot.growPartition {
+  config = lib.mkIf config.boot.growPartition {
     assertions = [
       {
         assertion = !config.boot.initrd.systemd.repart.enable && !config.systemd.repart.enable;
