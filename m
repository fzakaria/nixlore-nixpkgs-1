From: "David Javakhishvili" <david@underscore.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] New option to apply device tree overlays at runtime.
Date: Fri, 01 Mar 2024 10:58:18 +0000
Message-ID: <292530.patch.58f570a5f79f@nixpkgs.nixlore.dev>
In-Reply-To: <292530@nixpkgs.nixlore.dev>
References: <292530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292530/commits/58f570a5f79f15f4ac60beb8e9f79e308a7c5b89
X-GitHub-Login: dvdjv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/device-tree.nix         | 18 ++++++++++++++++++
 .../extlinux-conf-builder.sh                   | 16 ++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 6ab13c0eb709..df9429e29011 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -195,6 +195,20 @@ in
           '';
         };
 
+        runtimeOverlays = mkOption {
+          default = [];
+          example = literalExpression ''
+            [
+              "rockchip/overlay/rk3588-disable-led.dtbo"
+              "rockchip/overlay/rk3588-wifi-ap6275p.dtbo"
+            ]
+          '';
+          type = types.listOf types.str;
+          description = lib.mdDoc ''
+            List of overlays to apply at runtime, relative to the dtb base.
+          '';
+        };
+
         package = mkOption {
           default = null;
           type = types.nullOr types.path;
@@ -222,5 +236,9 @@ in
     hardware.deviceTree.package = if (cfg.overlays != [])
       then pkgs.deviceTree.applyOverlays filteredDTBs (withDTBOs cfg.overlays)
       else filteredDTBs;
+
+      system.extraSystemBuilderCmds = ''
+        echo ${builtins.concatStringsSep " " config.hardware.deviceTree.runtimeOverlays} > $out/devicetree-overlays
+      '';
   };
 }
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 1a0da0050291..d76f88fab75d 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -103,6 +103,10 @@ addEntry() {
         return
     fi
 
+    if [ -f "$path/devicetree-overlays" ]; then
+        local dtbOverlays="$(cat $path/devicetree-overlays)"
+    fi
+
     if [ -d "$dtbDir" ]; then
         # if a dtbName was specified explicitly, use that, else use FDTDIR
         if [ -n "$dtbName" ]; then
@@ -110,11 +114,23 @@ addEntry() {
         else
             echo "  FDTDIR ../nixos/$(basename $dtbs)"
         fi
+
+        if [ -n "$dtbOverlays" ]; then
+            echo -n "  FDTOVERLAYS"
+            for overlay in $dtbOverlays; do
+                echo -n " ../nixos/$(basename $dtbs)/${overlay}"
+            done
+            echo
+        fi
     else
         if [ -n "$dtbName" ]; then
             echo "Explicitly requested dtbName $dtbName, but there's no FDTDIR - bailing out." >&2
             exit 1
         fi
+        if [ -n "$dtbOverlays" ]; then
+            echo "Requested overlays $dtbOverlays, but there's no FDTDIR - bailing out." >&2
+            exit 1
+        fi
     fi
 }
 
