From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/lomiri: Add location service
Date: Wed, 19 Feb 2025 00:08:59 +0000
Message-ID: <383205.patch.af6b2ac9fe35@nixpkgs.nixlore.dev>
In-Reply-To: <383205@nixpkgs.nixlore.dev>
References: <383205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383205/commits/af6b2ac9fe35398f594e3d9aee19a2f9e709aa8c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/lomiri.nix      | 100 +++++++++++-------
 1 file changed, 60 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 77ae7770c0f5..a8eee8e827e1 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -7,6 +7,7 @@
 
 let
   cfg = config.services.desktopManager.lomiri;
+  hasLocationProvider = config.services.geoclue2.enable || config.services.gpsd.enable;
 in
 {
   options.services.desktopManager.lomiri = {
@@ -81,36 +82,40 @@ in
             libayatana-common
             ubports-click
           ])
-          ++ (with pkgs.lomiri; [
-            hfd-service
-            libusermetrics
-            lomiri
-            lomiri-calculator-app
-            lomiri-calendar-app
-            lomiri-camera-app
-            lomiri-clock-app
-            lomiri-content-hub
-            lomiri-docviewer-app
-            lomiri-download-manager
-            lomiri-filemanager-app
-            lomiri-gallery-app
-            lomiri-history-service
-            lomiri-mediaplayer-app
-            lomiri-music-app
-            lomiri-polkit-agent
-            lomiri-schemas # exposes some required dbus interfaces
-            lomiri-session # wrappers to properly launch the session
-            lomiri-sounds
-            lomiri-system-settings
-            lomiri-telephony-service
-            lomiri-terminal-app
-            lomiri-thumbnailer
-            lomiri-url-dispatcher
-            mediascanner2 # TODO possibly needs to be kicked off by graphical-session.target
-            morph-browser
-            qtmir # not having its desktop file for Xwayland available causes any X11 application to crash the session
-            teleports
-          ]);
+          ++ (
+            with pkgs.lomiri;
+            [
+              hfd-service
+              libusermetrics
+              lomiri
+              lomiri-calculator-app
+              lomiri-calendar-app
+              lomiri-camera-app
+              lomiri-clock-app
+              lomiri-content-hub
+              lomiri-docviewer-app
+              lomiri-download-manager
+              lomiri-filemanager-app
+              lomiri-gallery-app
+              lomiri-history-service
+              lomiri-mediaplayer-app
+              lomiri-music-app
+              lomiri-polkit-agent
+              lomiri-schemas # exposes some required dbus interfaces
+              lomiri-session # wrappers to properly launch the session
+              lomiri-sounds
+              lomiri-system-settings
+              lomiri-telephony-service
+              lomiri-terminal-app
+              lomiri-thumbnailer
+              lomiri-url-dispatcher
+              mediascanner2 # TODO possibly needs to be kicked off by graphical-session.target
+              morph-browser
+              qtmir # not having its desktop file for Xwayland available causes any X11 application to crash the session
+              teleports
+            ]
+            ++ lib.optionals hasLocationProvider [ lomiri-location-service ]
+          );
       };
 
       hardware = {
@@ -119,16 +124,26 @@ in
 
       networking.networkmanager.enable = lib.mkDefault true;
 
-      systemd.packages = with pkgs.lomiri; [
-        hfd-service
-        lomiri-download-manager
-      ];
+      systemd.packages =
+        with pkgs.lomiri;
+        [
+          hfd-service
+          lomiri-download-manager
+        ]
+        ++ lib.optionals hasLocationProvider [
+          lomiri-location-service
+        ];
 
-      services.dbus.packages = with pkgs.lomiri; [
-        hfd-service
-        libusermetrics
-        lomiri-download-manager
-      ];
+      services.dbus.packages =
+        with pkgs.lomiri;
+        [
+          hfd-service
+          libusermetrics
+          lomiri-download-manager
+        ]
+        ++ lib.optionals hasLocationProvider [
+          lomiri-location-service
+        ];
 
       # Copy-pasted basic stuff
       hardware.graphics.enable = lib.mkDefault true;
@@ -155,7 +170,7 @@ in
           ++ (
             with pkgs.lomiri;
             [ lomiri-telephony-service ]
-            ++ lib.optionals config.services.geoclue2.enable [ lomiri-indicator-location ]
+            ++ lib.optionals hasLocationProvider [ lomiri-indicator-location ]
             ++ lib.optionals config.networking.networkmanager.enable [ lomiri-indicator-network ]
           );
       };
@@ -248,6 +263,11 @@ in
               ExecStart = "${lib.getExe pkgs.lomiri.mediascanner2}";
             };
           };
+        }
+        // lib.optionalAttrs hasLocationProvider {
+          "lomiri-location-service-trust-stored" = {
+            wantedBy = [ "graphical-session.target" ];
+          };
         };
 
       systemd.services = {
