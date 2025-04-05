From: =?utf-8?q?Gy=C3=B6rgy_Kurucz?= <me@kuruczgy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: add devicetree support
Date: Sat, 05 Apr 2025 12:58:28 +0000
Message-ID: <396334.patch.de1fdb6310af@nixpkgs.nixlore.dev>
In-Reply-To: <396334@nixpkgs.nixlore.dev>
References: <396334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396334/commits/de1fdb6310af8f70c98746ba4550dc2799a03621
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 35 ++++++++++++++------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 76a1517d9dae..b79ebe1f8b26 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -17,12 +17,14 @@ let
       image,
       params,
       initrd,
+      devicetree,
     }:
     ''
       menuentry '${name}' --class ${class} {
         # Fallback to UEFI console for boot, efifb sometimes has difficulties.
         terminal_output console
 
+        ${lib.optionalString (devicetree != null) "devicetree ${devicetree}"}
         linux ${image} \''${isoboot} ${params}
         initrd ${initrd}
       }
@@ -47,6 +49,11 @@ let
         params = "init=${cfg.system.build.toplevel}/init ${toString cfg.boot.kernelParams} ${toString params}";
         image = "/boot/${cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile}";
         initrd = "/boot/${cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile}";
+        devicetree =
+          if cfg.hardware.deviceTree.enable then
+            "/boot/${cfg.hardware.deviceTree.package + "/" + cfg.hardware.deviceTree.name}"
+          else
+            null;
         class = "installer";
       };
     in
@@ -950,16 +957,24 @@ in
       let
         cfgFiles =
           cfg:
-          lib.optionals cfg.isoImage.showConfiguration [
-            {
-              source = cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
-              target = "/boot/" + cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
-            }
-            {
-              source = cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
-              target = "/boot/" + cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
-            }
-          ]
+          lib.optionals cfg.isoImage.showConfiguration (
+            [
+              {
+                source = cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
+                target = "/boot/" + cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
+              }
+              {
+                source = cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
+                target = "/boot/" + cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
+              }
+            ]
+            ++ lib.optionals cfg.hardware.deviceTree.enable [
+              {
+                source = cfg.hardware.deviceTree.package + "/" + cfg.hardware.deviceTree.name;
+                target = "/boot/" + cfg.hardware.deviceTree.package + "/" + cfg.hardware.deviceTree.name;
+              }
+            ]
+          )
           ++ lib.concatLists (
             lib.mapAttrsToList (_: { configuration, ... }: cfgFiles configuration) cfg.specialisation
           );
