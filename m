From: "MinerSebas" <scherthan_sebastian@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networking/wireless: Restart service on wpa_supplicant.conf changes
Date: Thu, 19 Sep 2024 12:52:12 +0000
Message-ID: <343019.patch.564b1c39eafa@nixpkgs.nixlore.dev>
In-Reply-To: <343019@nixpkgs.nixlore.dev>
References: <343019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343019/commits/564b1c39eafa2329336849ee3233bd90fa309033
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wpa_supplicant.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index e13d574c0d73..3aff2d294021 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -50,6 +50,8 @@ let
     ++ optional cfg.scanOnLowSignal ''bgscan="simple:30:-70:3600"''
     ++ optional (cfg.extraConfig != "") cfg.extraConfig);
 
+  configFile = pkgs.writeText "wpa_supplicant.conf" generatedConfig;
+
   # Creates a network block for wpa_supplicant.conf
   mkNetwork = opts:
   let
@@ -81,7 +83,7 @@ let
     let
       deviceUnit = optional (iface != null) "sys-subsystem-net-devices-${utils.escapeSystemdPath iface}.device";
       configStr = if cfg.allowAuxiliaryImperativeNetworks
-        then "-c /etc/wpa_supplicant.conf -I ${pkgs.writeText "wpa_supplicant.conf" generatedConfig}"
+        then "-c /etc/wpa_supplicant.conf -I ${configFile}"
         else "-c /etc/wpa_supplicant.conf";
     in {
       description = "WPA Supplicant instance" + optionalString (iface != null) " for interface ${iface}";
@@ -92,6 +94,7 @@ let
       requires = deviceUnit;
       wantedBy = [ "multi-user.target" ];
       stopIfChanged = false;
+      restartTriggers = [ configFile ];
 
       path = [ pkgs.wpa_supplicant ];
       # if `userControl.enable`, the supplicant automatically changes the permissions
@@ -517,7 +520,7 @@ in {
     hardware.wirelessRegulatoryDatabase = true;
 
     environment.etc."wpa_supplicant.conf" =
-      lib.mkIf (!cfg.allowAuxiliaryImperativeNetworks) { text = generatedConfig; };
+      lib.mkIf (!cfg.allowAuxiliaryImperativeNetworks) { source = configFile; };
 
     environment.systemPackages = [ pkgs.wpa_supplicant ];
     services.dbus.packages = optional cfg.dbusControlled pkgs.wpa_supplicant;
