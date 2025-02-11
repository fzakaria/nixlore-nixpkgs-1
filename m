From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.lomiri-weather-app: init
Date: Tue, 11 Feb 2025 22:43:52 +0000
Message-ID: <381300.patch.c9d24004a7b3@nixpkgs.nixlore.dev>
In-Reply-To: <381300@nixpkgs.nixlore.dev>
References: <381300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381300/commits/c9d24004a7b30dbd6aa5a13bd8d559b671273e67
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/lomiri-weather-app.nix            | 75 +++++++++++++++++++
 .../lomiri-weather-app/default.nix            |  2 +
 3 files changed, 78 insertions(+)
 create mode 100644 nixos/tests/lomiri-weather-app.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1283bb8bf3cd..7c1c20797d3f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -925,6 +925,7 @@ in
   lomiri-mediaplayer-app = runTest ./lomiri-mediaplayer-app.nix;
   lomiri-music-app = runTest ./lomiri-music-app.nix;
   lomiri-system-settings = runTest ./lomiri-system-settings.nix;
+  lomiri-weather-app = runTest ./lomiri-weather-app.nix;
   lorri = handleTest ./lorri/default.nix { };
   luks = runTest ./luks.nix;
   lvm2 = handleTest ./lvm2 { };
diff --git a/nixos/tests/lomiri-weather-app.nix b/nixos/tests/lomiri-weather-app.nix
new file mode 100644
index 000000000000..9edb49913585
--- /dev/null
+++ b/nixos/tests/lomiri-weather-app.nix
@@ -0,0 +1,75 @@
+{ lib, ... }:
+{
+  name = "lomiri-weather-app-standalone";
+  meta = {
+    maintainers = lib.teams.lomiri.members;
+    # This needs a Linux VM
+    platforms = lib.platforms.linux;
+  };
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      imports = [ ./common/x11.nix ];
+
+      services.xserver.enable = true;
+
+      environment = {
+        systemPackages =
+          with pkgs;
+          [
+            xdotool # mouse movement
+          ]
+          ++ (with pkgs.lomiri-qt6; [
+            suru-icon-theme
+            lomiri-weather-app
+          ]);
+        variables = {
+          UITK_ICON_THEME = "suru";
+        };
+      };
+
+      i18n.supportedLocales = [ "all" ];
+
+      fonts = {
+        packages = with pkgs; [
+          # Intended font & helps with OCR
+          ubuntu-classic
+        ];
+      };
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("lomiri weather launches"):
+        machine.succeed("lomiri-weather-app >&2 &")
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(5)
+        machine.wait_for_text(r"(weather.ubports|location|Manually)")
+        machine.screenshot("lomiri-weather_open")
+
+    with subtest("lomiri weather works"):
+        machine.succeed("xdotool mousemove 530 750 click 1") # Locations page
+        machine.sleep(5)
+        machine.wait_for_text(r"(No locations|Tap|plus|search)")
+
+        # would need proper network connections to geonames & open-meteo to check further functionality
+        machine.screenshot("lomiri-weather_works")
+
+    machine.succeed("pgrep -afx lomiri-weather-app >&2")
+    machine.succeed("pkill -efx lomiri-weather-app >&2")
+    machine.wait_until_fails("pgrep -afx lomiri-weather-app >&2")
+
+    with subtest("lomiri weather localisation works"):
+        machine.succeed("env LANG=de_DE.UTF-8 lomiri-weather-app >&2 &")
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(5)
+        machine.wait_for_text(r"(Standort|Wischen|manuell)")
+        machine.screenshot("lomiri-weather_localised")
+  '';
+}
diff --git a/pkgs/desktops/lomiri/applications/lomiri-weather-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-weather-app/default.nix
index 7f23210bee90..8f8c6cd142ff 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-weather-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-weather-app/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitLab,
   unstableGitUpdater,
+  nixosTests,
   cmake,
   flatbuffers,
   gettext,
@@ -92,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    tests.vm = nixosTests.lomiri-weather-app;
     updateScript = unstableGitUpdater { tagPrefix = "v"; };
   };
 
