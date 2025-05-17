From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/i3: replace extraPackages option with includeDefaultPackages
Date: Sat, 17 May 2025 22:18:35 +0000
Message-ID: <408167.patch.f6b4e63c331f@nixpkgs.nixlore.dev>
In-Reply-To: <408167@nixpkgs.nixlore.dev>
References: <408167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408167/commits/f6b4e63c331f0829ed37c4c7ac4a7f7f8dff974a
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/i3.nix       | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index 47c927b85456..8a7504ccab3b 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -13,6 +13,11 @@ let
     systemctl --user import-environment PATH DISPLAY XAUTHORITY DESKTOP_SESSION XDG_CONFIG_DIRS XDG_DATA_DIRS XDG_RUNTIME_DIR XDG_SESSION_ID DBUS_SESSION_BUS_ADDRESS || true
     dbus-update-activation-environment --systemd --all || true
   '';
+  defaultPackages = [
+    dmenu
+    i3status
+    i3lock
+  ];
 in
 
 {
@@ -47,23 +52,8 @@ in
 
     package = mkPackageOption pkgs "i3" { };
 
-    extraPackages = mkOption {
-      type = with types; listOf package;
-      default = with pkgs; [
-        dmenu
-        i3status
-        i3lock
-      ];
-      defaultText = literalExpression ''
-        with pkgs; [
-          dmenu
-          i3status
-          i3lock
-        ]
-      '';
-      description = ''
-        Extra packages to be installed system wide.
-      '';
+    includeDefaultPackages = (mkEnableOption "extra default packages (dmenu, i3status, i3lock)") // {
+      default = true;
     };
   };
 
@@ -81,7 +71,9 @@ in
         '';
       }
     ];
-    environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
+    environment.systemPackages = [
+      cfg.package
+    ] ++ optionals cfg.includeDefaultPackages defaultPackages;
     environment.etc."i3/config" = mkIf (cfg.configFile != null) {
       source = cfg.configFile;
     };
@@ -95,5 +87,15 @@ in
       "i3-gaps"
       "enable"
     ] "i3-gaps was merged into i3. Use services.xserver.windowManager.i3.enable instead.")
+    (mkRemovedOptionModule
+      [
+        "services"
+        "xserver"
+        "windowManager"
+        "i3"
+        "extraPackages"
+      ]
+      "Move any packages you configured here to environment.systemPackages and set services.x11.window-managers.i3.includeDefaultPackages to 'false' to disable the defaults."
+    )
   ];
 }
