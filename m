From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] maintainers: add cbingman
Date: Sun, 13 Oct 2024 16:16:53 +0000
Message-ID: <348301.patch.1d8baaa7491b@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/1d8baaa7491bab503bff6cdb5fa10ed6c1d67796
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 6 ++++++
 nixos/modules/services/hardware/usbipd.nix | 5 +++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b1246893c90b..b142a90bf2a1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3756,6 +3756,12 @@
     matrix = "@cedric:cbarrete.com";
     name = "Cédric Barreteau";
   };
+  cbingman = {
+    name = "Christian Bingman";
+    email = "maintainer@christianbingman.com";
+    github = "ChristianBingman";
+    githubId = 42191425;
+  };
   cbleslie = {
     email = "cameronleslie@gmail.com";
     github = "cbleslie";
diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 64511058ad7b..97f853467196 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -41,8 +41,8 @@ in {
     boot.extraModulePackages = [ cfg.kernelPackage ];
     boot.kernelModules = [ "usbip-core" "usbip-host" ];
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 3240 ];
-    services.udev.extraRules = strings.concatLines 
-      ((map (dev: 
+    services.udev.extraRules = strings.concatLines
+      ((map (dev:
         "ACTION==\"add\", SUBSYSTEM==\"usb\", ATTRS{idProduct}==\"${dev.productid}\", ATTRS{idVendor}==\"${dev.vendorid}\", RUN+=\"${pkgs.systemd}/bin/systemctl restart usbip-${dev.vendorid}:${dev.productid}.service\"") cfg.devices));
 
     systemd.services = (builtins.listToAttrs (map (dev: { name = "usbip-${dev.vendorid}:${dev.productid}"; value = {
@@ -72,4 +72,5 @@ in {
         };
       };
   };
+  meta.maintainers = with maintainers; [ cbingman ];
 }
