From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/klipper: build genconf, firmware & flasher using package opt
Date: Fri, 03 Jan 2025 16:28:16 +0000
Message-ID: <370659.patch.39e4dd9d60a5@nixpkgs.nixlore.dev>
In-Reply-To: <370659@nixpkgs.nixlore.dev>
References: <370659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370659/commits/39e4dd9d60a53d3fffcc3df697babe30d8cbc550
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index b2345cbf7f33..bac0c5cf14bb 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -227,9 +227,11 @@ in
       };
 
     environment.systemPackages =
-      with pkgs;
       let
         default = a: b: if a != null then a else b;
+        genconf = pkgs.klipper-genconf.override {
+          klipper = cfg.package;
+        };
         firmwares = lib.filterAttrs (n: v: v != null) (
           lib.mapAttrs (
             mcu:
@@ -241,6 +243,7 @@ in
             }:
             if enable then
               pkgs.klipper-firmware.override {
+                klipper = cfg.package;
                 mcu = lib.strings.sanitizeDerivationName mcu;
                 firmwareConfig = configFile;
               }
@@ -251,14 +254,15 @@ in
         firmwareFlasher = lib.mapAttrsToList (
           mcu: firmware:
           pkgs.klipper-flash.override {
-            mcu = lib.strings.sanitizeDerivationName mcu;
+            klipper = cfg.package;
             klipper-firmware = firmware;
+            mcu = lib.strings.sanitizeDerivationName mcu;
             flashDevice = default cfg.firmwares."${mcu}".serial cfg.settings."${mcu}".serial;
             firmwareConfig = cfg.firmwares."${mcu}".configFile;
           }
         ) (lib.filterAttrs (mcu: firmware: cfg.firmwares."${mcu}".enableKlipperFlash) firmwares);
       in
-      [ klipper-genconf ] ++ firmwareFlasher ++ lib.attrValues firmwares;
+      [ genconf ] ++ firmwareFlasher ++ lib.attrValues firmwares;
   };
   meta.maintainers = [
     lib.maintainers.cab404
