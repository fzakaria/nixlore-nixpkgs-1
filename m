From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] lomiri: nixfmt
Date: Sun, 04 Aug 2024 11:19:26 +0000
Message-ID: <332220.patch.597cfd2e33f9@nixpkgs.nixlore.dev>
In-Reply-To: <332220@nixpkgs.nixlore.dev>
References: <332220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332220/commits/597cfd2e33f919a8e69f5545a2e91a3c89dce3f1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix | 123 ++++++++++++++++---------------
 1 file changed, 64 insertions(+), 59 deletions(-)

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index af6652878c97..ab8adb6d97f8 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -1,67 +1,72 @@
-{ config
-, lib
-, pkgs
-, libsForQt5
+{
+  config,
+  lib,
+  pkgs,
+  libsForQt5,
 }:
 
 let
-  packages = self: let
-    inherit (self) callPackage;
-  in {
-    #### Core Apps
-    lomiri = callPackage ./applications/lomiri { };
-    lomiri-calculator-app = callPackage ./applications/lomiri-calculator-app { };
-    lomiri-camera-app = callPackage ./applications/lomiri-camera-app { };
-    lomiri-clock-app = callPackage ./applications/lomiri-clock-app { };
-    lomiri-filemanager-app = callPackage ./applications/lomiri-filemanager-app { };
-    lomiri-system-settings-unwrapped = callPackage ./applications/lomiri-system-settings { };
-    lomiri-system-settings = callPackage ./applications/lomiri-system-settings/wrapper.nix { };
-    lomiri-terminal-app = callPackage ./applications/lomiri-terminal-app { };
-    morph-browser = callPackage ./applications/morph-browser { };
-    teleports = callPackage ./applications/teleports { };
+  packages =
+    self:
+    let
+      inherit (self) callPackage;
+    in
+    {
+      #### Core Apps
+      lomiri = callPackage ./applications/lomiri { };
+      lomiri-calculator-app = callPackage ./applications/lomiri-calculator-app { };
+      lomiri-camera-app = callPackage ./applications/lomiri-camera-app { };
+      lomiri-clock-app = callPackage ./applications/lomiri-clock-app { };
+      lomiri-filemanager-app = callPackage ./applications/lomiri-filemanager-app { };
+      lomiri-system-settings-unwrapped = callPackage ./applications/lomiri-system-settings { };
+      lomiri-system-settings = callPackage ./applications/lomiri-system-settings/wrapper.nix { };
+      lomiri-terminal-app = callPackage ./applications/lomiri-terminal-app { };
+      morph-browser = callPackage ./applications/morph-browser { };
+      teleports = callPackage ./applications/teleports { };
 
-    #### Data
-    lomiri-schemas = callPackage ./data/lomiri-schemas { };
-    lomiri-session = callPackage ./data/lomiri-session { };
-    lomiri-sounds = callPackage ./data/lomiri-sounds { };
-    lomiri-wallpapers = callPackage ./data/lomiri-wallpapers { };
-    suru-icon-theme = callPackage ./data/suru-icon-theme { };
+      #### Data
+      lomiri-schemas = callPackage ./data/lomiri-schemas { };
+      lomiri-session = callPackage ./data/lomiri-session { };
+      lomiri-sounds = callPackage ./data/lomiri-sounds { };
+      lomiri-wallpapers = callPackage ./data/lomiri-wallpapers { };
+      suru-icon-theme = callPackage ./data/suru-icon-theme { };
 
-    #### Development tools / libraries
-    cmake-extras = callPackage ./development/cmake-extras { };
-    deviceinfo = callPackage ./development/deviceinfo { };
-    geonames = callPackage ./development/geonames { };
-    gmenuharness = callPackage ./development/gmenuharness { };
-    libusermetrics = callPackage ./development/libusermetrics { };
-    lomiri-api = callPackage ./development/lomiri-api { };
-    lomiri-app-launch = callPackage ./development/lomiri-app-launch { };
-    qtmir = callPackage ./development/qtmir { };
-    trust-store = callPackage ./development/trust-store { };
-    u1db-qt = callPackage ./development/u1db-qt { };
+      #### Development tools / libraries
+      cmake-extras = callPackage ./development/cmake-extras { };
+      deviceinfo = callPackage ./development/deviceinfo { };
+      geonames = callPackage ./development/geonames { };
+      gmenuharness = callPackage ./development/gmenuharness { };
+      libusermetrics = callPackage ./development/libusermetrics { };
+      lomiri-api = callPackage ./development/lomiri-api { };
+      lomiri-app-launch = callPackage ./development/lomiri-app-launch { };
+      qtmir = callPackage ./development/qtmir { };
+      trust-store = callPackage ./development/trust-store { };
+      u1db-qt = callPackage ./development/u1db-qt { };
 
-    #### QML / QML-related
-    lomiri-action-api = callPackage ./qml/lomiri-action-api { };
-    lomiri-notifications = callPackage ./qml/lomiri-notifications { };
-    lomiri-push-qml = callPackage ./qml/lomiri-push-qml { };
-    lomiri-settings-components = callPackage ./qml/lomiri-settings-components { };
-    lomiri-ui-extras = callPackage ./qml/lomiri-ui-extras { };
-    lomiri-ui-toolkit = callPackage ./qml/lomiri-ui-toolkit { };
-    qqc2-suru-style = callPackage ./qml/qqc2-suru-style { };
+      #### QML / QML-related
+      lomiri-action-api = callPackage ./qml/lomiri-action-api { };
+      lomiri-notifications = callPackage ./qml/lomiri-notifications { };
+      lomiri-push-qml = callPackage ./qml/lomiri-push-qml { };
+      lomiri-settings-components = callPackage ./qml/lomiri-settings-components { };
+      lomiri-ui-extras = callPackage ./qml/lomiri-ui-extras { };
+      lomiri-ui-toolkit = callPackage ./qml/lomiri-ui-toolkit { };
+      qqc2-suru-style = callPackage ./qml/qqc2-suru-style { };
 
-    #### Services
-    biometryd = callPackage ./services/biometryd { };
-    content-hub = callPackage ./services/content-hub { };
-    hfd-service = callPackage ./services/hfd-service { };
-    history-service = callPackage ./services/history-service { };
-    lomiri-download-manager = callPackage ./services/lomiri-download-manager { };
-    lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
-    lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
-    lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
-    lomiri-url-dispatcher = callPackage ./services/lomiri-url-dispatcher { };
-    mediascanner2 = callPackage ./services/mediascanner2 { };
-    telephony-service = callPackage ./services/telephony-service { };
-  };
+      #### Services
+      biometryd = callPackage ./services/biometryd { };
+      content-hub = callPackage ./services/content-hub { };
+      hfd-service = callPackage ./services/hfd-service { };
+      history-service = callPackage ./services/history-service { };
+      lomiri-download-manager = callPackage ./services/lomiri-download-manager { };
+      lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
+      lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
+      lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
+      lomiri-url-dispatcher = callPackage ./services/lomiri-url-dispatcher { };
+      mediascanner2 = callPackage ./services/mediascanner2 { };
+      telephony-service = callPackage ./services/telephony-service { };
+    };
 in
-  lib.makeScope libsForQt5.newScope packages // lib.optionalAttrs config.allowAliases {
-    lomiri-system-settings-security-privacy = lib.warn "`lomiri-system-settings-security-privacy` upstream was merged into `lomiri-system-settings`. Please use `pkgs.lomiri.lomiri-system-settings-unwrapped` if you need to directly access the plugins that belonged to this project." pkgs.lomiri.lomiri-system-settings-unwrapped; # Added on 2024-08-08
-  }
+lib.makeScope libsForQt5.newScope packages
+// lib.optionalAttrs config.allowAliases {
+  lomiri-system-settings-security-privacy = lib.warn "`lomiri-system-settings-security-privacy` upstream was merged into `lomiri-system-settings`. Please use `pkgs.lomiri.lomiri-system-settings-unwrapped` if you need to directly access the plugins that belonged to this project." pkgs.lomiri.lomiri-system-settings-unwrapped; # Added on 2024-08-08
+}
