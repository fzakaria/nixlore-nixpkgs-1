From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Nount all devices with same PID/VID and use latest kernel package
Date: Sun, 13 Oct 2024 16:16:56 +0000
Message-ID: <348301.patch.7c385d245abb@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/7c385d245abbc5d3c8f190d35417fd9293147f47
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 26 +++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 6de8989198c4..533b98bdf24d 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -23,8 +23,9 @@ in
     enable = mkEnableOption "usbip server";
     kernelPackage = mkOption {
       type = types.package;
-      default = config.boot.kernelPackages.usbip;
+      default = pkgs.linuxPackages_latest.usbip;
       description = "The kernel module package to install.";
+      example = config.boot.kernelPackages.usbip;
     };
     devices = mkOption {
       type = types.listOf device;
@@ -66,15 +67,17 @@ in
             script = ''
               set +e
               devices=$(${cfg.kernelPackage}/bin/usbip list -l | grep -E "^.*- busid.*(${dev.vendorid}:${dev.productid})" )
-              output=$(${cfg.kernelPackage}/bin/usbip -d bind -b $(echo $devices | ${pkgs.gawk}/bin/awk '{ print $3 }') 2>&1)
-              code=$?
+              echo $devices | while read device; do
+                output=$(${cfg.kernelPackage}/bin/usbip -d bind -b $(echo $device | ${pkgs.gawk}/bin/awk '{ print $3 }') 2>&1)
+                code=$?
 
-              echo $output
-              if [[ $output =~ "already bound" ]]; then
-                exit 0
-              else
-                exit $code
-              fi
+                echo $output
+                if [[ $output =~ "already bound" ]] || [ $code -eq 0 ]; then
+                  continue
+                else
+                  exit $code
+                fi
+              done
             '';
             serviceConfig.Type = "oneshot";
             serviceConfig.RemainAfterExit = true;
@@ -85,7 +88,10 @@ in
       // {
         usbipd = {
           wantedBy = [ "multi-user.target" ];
-          serviceConfig.ExecStart = "${cfg.kernelPackage}/bin/usbipd -D";
+          script = ''
+            ${pkgs.kmod}/bin/modprobe usbip-host usbip-core
+            exec ${cfg.kernelPackage}/bin/usbipd -D
+          '';
           serviceConfig.Type = "forking";
         };
       };
