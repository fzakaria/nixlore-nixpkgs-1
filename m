From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/49] nixos/boot.loader.generationsDir: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:18 +0000
Message-ID: <369420.patch.ad71aca81316@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/ad71aca81316183555d9452db0efd632d4b2504c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/generations-dir/generations-dir.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
index 397326899d8d..aa066825c700 100644
--- a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
+++ b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   generationsDirBuilder = pkgs.substituteAll {
@@ -19,9 +16,9 @@ in
 
     boot.loader.generationsDir = {
 
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to create symlinks to the system generations under
           `/boot`.  When enabled,
@@ -38,9 +35,9 @@ in
         '';
       };
 
-      copyKernels = mkOption {
+      copyKernels = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to copy the necessary boot files into /boot, so
           /nix/store is not needed by the boot loader.
@@ -52,7 +49,7 @@ in
   };
 
 
-  config = mkIf config.boot.loader.generationsDir.enable {
+  config = lib.mkIf config.boot.loader.generationsDir.enable {
 
     system.build.installBootLoader = generationsDirBuilder;
     system.boot.loader.id = "generationsDir";
