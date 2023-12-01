From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma5: Enable iio-sensor-proxy on plasma desktop
Date: Fri, 01 Dec 2023 10:03:24 +0000
Message-ID: <271393.patch.3d99c45a7f6d@nixpkgs.nixlore.dev>
In-Reply-To: <271393@nixpkgs.nixlore.dev>
References: <271393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271393/commits/3d99c45a7f6d18a4c596025295c52b6658b15ac8
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 9cc7c4381620..0df0f0d74f04 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -391,6 +391,11 @@ in
       environment.etc."xdg/kdeglobals".text = lib.generators.toINI {} cfg.kdeglobals;
     })
 
+    (mkIf (cfg.enable || cfg.mobile.enable) {
+      # Required for autorotate
+      hardware.sensor.iio.enable = lib.mkDefault true;
+    })
+
     # Plasma Desktop
     (mkIf cfg.enable {
 
@@ -509,8 +514,6 @@ in
       hardware.bluetooth.enable = true;
       hardware.pulseaudio.enable = true;
       networking.networkmanager.enable = true;
-      # Required for autorotate
-      hardware.sensor.iio.enable = lib.mkDefault true;
 
       # Recommendations can be found here:
       #  - https://invent.kde.org/plasma-mobile/plasma-phone-settings/-/tree/master/etc/xdg
