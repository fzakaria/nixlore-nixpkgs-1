From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wireplumber: drop hack for systemwide setups
Date: Fri, 06 Sep 2024 17:59:01 +0000
Message-ID: <340154.patch.a0134dd1d8c2@nixpkgs.nixlore.dev>
In-Reply-To: <340154@nixpkgs.nixlore.dev>
References: <340154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340154/commits/a0134dd1d8c2cf71ef8d10b7566ccbeb39e81d84
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not be necessary with 0.5.6.
---
 .../services/desktops/pipewire/wireplumber.nix     | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
index c924801bcd8b..cccb892cecf7 100644
--- a/nixos/modules/services/desktops/pipewire/wireplumber.nix
+++ b/nixos/modules/services/desktops/pipewire/wireplumber.nix
@@ -215,17 +215,6 @@ in
         }
       '';
 
-      systemwideConfigPkg = pkgs.writeTextDir "share/wireplumber/wireplumber.conf.d/90-nixos-systemwide.conf" ''
-        # When running system-wide, we don't have logind to call ReserveDevice,
-        # And bluetooth logind integration needs to be disabled
-        wireplumber.profiles = {
-          main = {
-            support.reserve-device = disabled
-            monitor.bluez.seat-monitoring = disabled
-          }
-        }
-      '';
-
       extraConfigPkg = pkgs.buildEnv {
         name = "wireplumber-extra-config";
         paths = mapConfigToFiles cfg.extraConfig;
@@ -240,8 +229,7 @@ in
 
       configPackages = cfg.configPackages
         ++ [ extraConfigPkg extraScriptsPkg ]
-        ++ optional (!pwUsedForAudio) pwNotForAudioConfigPkg
-        ++ optional pwCfg.systemWide systemwideConfigPkg;
+        ++ optional (!pwUsedForAudio) pwNotForAudioConfigPkg;
 
       configs = pkgs.buildEnv {
         name = "wireplumber-configs";
