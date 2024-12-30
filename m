From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/49] nixos/boot.loader.external: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:17 +0000
Message-ID: <369420.patch.10484a749c6f@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/10484a749c6f06818ed9befa022f1910b0436579
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/external/external.nix  | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
index f159aa498f87..a3e21b1be5c2 100644
--- a/nixos/modules/system/boot/loader/external/external.nix
+++ b/nixos/modules/system/boot/loader/external/external.nix
@@ -4,15 +4,12 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.boot.loader.external;
 in
 {
   meta = {
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       cole-h
       grahamc
       raitobezarius
@@ -21,10 +18,10 @@ in
   };
 
   options.boot.loader.external = {
-    enable = mkEnableOption "using an external tool to install your bootloader";
+    enable = lib.mkEnableOption "using an external tool to install your bootloader";
 
-    installHook = mkOption {
-      type = with types; path;
+    installHook = lib.mkOption {
+      type = with lib.types; path;
       description = ''
         The full path to a program of your choosing which performs the bootloader installation process.
 
@@ -33,11 +30,11 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     boot.loader = {
-      grub.enable = mkDefault false;
-      systemd-boot.enable = mkDefault false;
-      supportsInitrdSecrets = mkDefault false;
+      grub.enable = lib.mkDefault false;
+      systemd-boot.enable = lib.mkDefault false;
+      supportsInitrdSecrets = lib.mkDefault false;
     };
 
     system.build.installBootLoader = cfg.installHook;
