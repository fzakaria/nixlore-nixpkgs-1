From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lomiri-system-settings: Switch to runTest
Date: Tue, 04 Mar 2025 12:38:07 +0000
Message-ID: <386999.patch.91be6b3c8ff6@nixpkgs.nixlore.dev>
In-Reply-To: <386999@nixpkgs.nixlore.dev>
References: <386999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386999/commits/91be6b3c8ff6a508a611ff17dc3886a18940c8b5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |   2 +-
 nixos/tests/lomiri-system-settings.nix | 306 ++++++++++++-------------
 2 files changed, 153 insertions(+), 155 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a9b33559d1c7..76d4fa4a6304 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -622,7 +622,7 @@ in {
   lomiri-mediaplayer-app = runTest ./lomiri-mediaplayer-app.nix;
   lomiri-music-app = runTest ./lomiri-music-app.nix;
   lomiri-gallery-app = runTest ./lomiri-gallery-app.nix;
-  lomiri-system-settings = handleTest ./lomiri-system-settings.nix {};
+  lomiri-system-settings = runTest ./lomiri-system-settings.nix;
   lorri = handleTest ./lorri/default.nix {};
   lxqt = handleTest ./lxqt.nix {};
   ly = handleTest ./ly.nix {};
diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
index 407e58eb7847..ab6dfe53630b 100644
--- a/nixos/tests/lomiri-system-settings.nix
+++ b/nixos/tests/lomiri-system-settings.nix
@@ -1,165 +1,163 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "lomiri-system-settings-standalone";
-    meta.maintainers = lib.teams.lomiri.members;
-
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        imports = [
-          ./common/x11.nix
+{ pkgs, lib, ... }:
+{
+  name = "lomiri-system-settings-standalone";
+  meta.maintainers = lib.teams.lomiri.members;
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      imports = [
+        ./common/x11.nix
+      ];
+
+      services.xserver.enable = true;
+
+      environment = {
+        systemPackages = with pkgs.lomiri; [
+          suru-icon-theme
+          lomiri-system-settings
         ];
-
-        services.xserver.enable = true;
-
-        environment = {
-          systemPackages = with pkgs.lomiri; [
-            suru-icon-theme
-            lomiri-system-settings
-          ];
-          variables = {
-            UITK_ICON_THEME = "suru";
-          };
+        variables = {
+          UITK_ICON_THEME = "suru";
         };
-
-        i18n.supportedLocales = [ "all" ];
-
-        fonts.packages = with pkgs; [
-          # Intended font & helps with OCR
-          ubuntu-classic
-        ];
-
-        services.upower.enable = true;
       };
 
-    enableOCR = true;
-
-    testScript =
-      let
-        settingsPages = [
-          # Base pages
-          {
-            name = "wifi";
-            type = "internal";
-            element = "networks";
-          }
-          {
-            name = "bluetooth";
-            type = "internal";
-            element = "discoverable|None detected";
-          }
-          # only text we can really look for with VPN is on a button, OCR on CI struggles with it
-          {
-            name = "vpn";
-            type = "internal";
-            element = "Add|Manual|Configuration";
-            skipOCR = true;
-          }
-          {
-            name = "appearance";
-            type = "internal";
-            element = "Background image|blur effects";
-          }
-          {
-            name = "desktop";
-            type = "internal";
-            element = "workspaces|Icon size";
-          }
-          {
-            name = "sound";
-            type = "internal";
-            element = "Silent Mode|Message sound";
-          }
-          {
-            name = "language";
-            type = "internal";
-            element = "Display language|External keyboard";
-          }
-          {
-            name = "notification";
-            type = "internal";
-            element = "Apps that notify";
-          }
-          {
-            name = "gestures";
-            type = "internal";
-            element = "Edge drag";
-          }
-          {
-            name = "mouse";
-            type = "internal";
-            element = "Cursor speed|Wheel scrolling speed";
-          }
-          {
-            name = "timedate";
-            type = "internal";
-            element = "Time zone|Set the time and date";
-          }
-
-          # External plugins
-          {
-            name = "security-privacy";
-            type = "external";
-            element = "Locking|unlocking|permissions";
-            elementLocalised = "Sperren|Entsperren|Berechtigungen";
-          }
-        ];
-      in
+      i18n.supportedLocales = [ "all" ];
+
+      fonts.packages = with pkgs; [
+        # Intended font & helps with OCR
+        ubuntu-classic
+      ];
+
+      services.upower.enable = true;
+    };
+
+  enableOCR = true;
+
+  testScript =
+    let
+      settingsPages = [
+        # Base pages
+        {
+          name = "wifi";
+          type = "internal";
+          element = "networks";
+        }
+        {
+          name = "bluetooth";
+          type = "internal";
+          element = "discoverable|None detected";
+        }
+        # only text we can really look for with VPN is on a button, OCR on CI struggles with it
+        {
+          name = "vpn";
+          type = "internal";
+          element = "Add|Manual|Configuration";
+          skipOCR = true;
+        }
+        {
+          name = "appearance";
+          type = "internal";
+          element = "Background image|blur effects";
+        }
+        {
+          name = "desktop";
+          type = "internal";
+          element = "workspaces|Icon size";
+        }
+        {
+          name = "sound";
+          type = "internal";
+          element = "Silent Mode|Message sound";
+        }
+        {
+          name = "language";
+          type = "internal";
+          element = "Display language|External keyboard";
+        }
+        {
+          name = "notification";
+          type = "internal";
+          element = "Apps that notify";
+        }
+        {
+          name = "gestures";
+          type = "internal";
+          element = "Edge drag";
+        }
+        {
+          name = "mouse";
+          type = "internal";
+          element = "Cursor speed|Wheel scrolling speed";
+        }
+        {
+          name = "timedate";
+          type = "internal";
+          element = "Time zone|Set the time and date";
+        }
+
+        # External plugins
+        {
+          name = "security-privacy";
+          type = "external";
+          element = "Locking|unlocking|permissions";
+          elementLocalised = "Sperren|Entsperren|Berechtigungen";
+        }
+      ];
+    in
+    ''
+      machine.wait_for_x()
+
+      with subtest("lomiri system settings launches"):
+          machine.execute("lomiri-system-settings >&2 &")
+          machine.wait_for_text("System Settings")
+          machine.screenshot("lss_open")
+
+      # Move focus to start of plugins list for following list of tests
+      machine.send_key("tab")
+      machine.send_key("tab")
+      machine.screenshot("lss_focus")
+
+      # tab through & open all sub-menus, to make sure none of them fail
+    ''
+    + (lib.strings.concatMapStringsSep "\n" (
+      page:
+      ''
+        machine.send_key("tab")
+        machine.send_key("kp_enter")
+      ''
+      + lib.optionalString (!(page.skipOCR or false)) ''
+        with subtest("lomiri system settings ${page.name} works"):
+            machine.wait_for_text(r"(${page.element})")
+            machine.screenshot("lss_page_${page.name}")
       ''
-        machine.wait_for_x()
+    ) settingsPages)
+    + ''
 
-        with subtest("lomiri system settings launches"):
-            machine.execute("lomiri-system-settings >&2 &")
-            machine.wait_for_text("System Settings")
-            machine.screenshot("lss_open")
+      machine.execute("pkill -f lomiri-system-settings")
 
-        # Move focus to start of plugins list for following list of tests
-        machine.send_key("tab")
-        machine.send_key("tab")
-        machine.screenshot("lss_focus")
+      with subtest("lomiri system settings localisation works"):
+          machine.execute("env LANG=de_DE.UTF-8 lomiri-system-settings >&2 &")
+          machine.wait_for_text("Systemeinstellungen")
+          machine.screenshot("lss_localised_open")
 
-        # tab through & open all sub-menus, to make sure none of them fail
+      # Move focus to start of plugins list for following list of tests
+      machine.send_key("tab")
+      machine.send_key("tab")
+      machine.screenshot("lss_focus_localised")
+
+    ''
+    + (lib.strings.concatMapStringsSep "\n" (
+      page:
       ''
-      + (lib.strings.concatMapStringsSep "\n" (
-        page:
-        ''
-          machine.send_key("tab")
-          machine.send_key("kp_enter")
-        ''
-        + lib.optionalString (!(page.skipOCR or false)) ''
-          with subtest("lomiri system settings ${page.name} works"):
-              machine.wait_for_text(r"(${page.element})")
-              machine.screenshot("lss_page_${page.name}")
-        ''
-      ) settingsPages)
-      + ''
-
-        machine.execute("pkill -f lomiri-system-settings")
-
-        with subtest("lomiri system settings localisation works"):
-            machine.execute("env LANG=de_DE.UTF-8 lomiri-system-settings >&2 &")
-            machine.wait_for_text("Systemeinstellungen")
-            machine.screenshot("lss_localised_open")
-
-        # Move focus to start of plugins list for following list of tests
-        machine.send_key("tab")
         machine.send_key("tab")
-        machine.screenshot("lss_focus_localised")
-
+        machine.send_key("kp_enter")
+      ''
+      + lib.optionalString (page.type == "external") ''
+        with subtest("lomiri system settings ${page.name} localisation works"):
+            machine.wait_for_text(r"(${page.elementLocalised})")
+            machine.screenshot("lss_localised_page_${page.name}")
       ''
-      + (lib.strings.concatMapStringsSep "\n" (
-        page:
-        ''
-          machine.send_key("tab")
-          machine.send_key("kp_enter")
-        ''
-        + lib.optionalString (page.type == "external") ''
-          with subtest("lomiri system settings ${page.name} localisation works"):
-              machine.wait_for_text(r"(${page.elementLocalised})")
-              machine.screenshot("lss_localised_page_${page.name}")
-        ''
-      ) settingsPages)
-      + '''';
-  }
-)
+    ) settingsPages)
+    + '''';
+}
