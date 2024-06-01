From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/aporia: Add nixos-wm
Date: Sat, 01 Jun 2024 07:26:34 +0000
Message-ID: <316347.patch.a8dd834f9a67@nixpkgs.nixlore.dev>
In-Reply-To: <316347@nixpkgs.nixlore.dev>
References: <316347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316347/commits/a8dd834f9a673f5eaaa7beec3424137b736c8eec
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/display-managers/aporia.nix      | 63 ++++++++++-------
 .../services/display-managers/default.nix     |  7 +-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/aporia/default.nix                |  5 ++
 nixos/tests/aporia/wayland.nix                | 43 ++++++++++++
 nixos/tests/aporia/x11.nix                    | 70 +++++++++++++++++++
 6 files changed, 162 insertions(+), 27 deletions(-)
 create mode 100644 nixos/tests/aporia/default.nix
 create mode 100644 nixos/tests/aporia/wayland.nix
 create mode 100644 nixos/tests/aporia/x11.nix

diff --git a/nixos/modules/services/display-managers/aporia.nix b/nixos/modules/services/display-managers/aporia.nix
index 5e2f4ef99c62..a98b8652ae0e 100644
--- a/nixos/modules/services/display-managers/aporia.nix
+++ b/nixos/modules/services/display-managers/aporia.nix
@@ -1,7 +1,13 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.services.displayManager.aporia;
-in {
+in
+{
   options = {
     services.displayManager.aporia = {
       enable = lib.mkEnableOption "aporia as the display manager";
@@ -53,29 +59,34 @@ in {
     };
 
     environment = lib.mkMerge [
-      (let
-       session-prefix = config.services.displayManager.sessionData.desktops;
-      in {
-        etc."aporia/config".text = (lib.optionalString (cfg.settings.ascii.text != null) ''
-        # Ascii is the name of the ascii file to use
-        ascii = ${cfg.settings.ascii.name}
-        '') + ''
-        # The size of the box in the top left.
-        # Warning: values lower than 35 will not display properly.
-        box_width = ${builtins.toString cfg.settings.box-width}
-
-        # The shutdown and reboot commands to use
-        shutdown_command = ${cfg.settings.commands.shutdown}
-        reboot_command = ${cfg.settings.commands.reboot}
-
-        # The paths to search for desktop files
-        xsessions_path = "${session-prefix}/share/xsessions
-        wayland_sessions_path = ${session-prefix}/share/wayland-sessions
-        '';
-
-        pathsToLink = [ "/share/aporia" ];
-        systemPackages = [ cfg.package ];
-      })
+      (
+        let
+          session-prefix = config.services.displayManager.sessionData.desktops;
+        in
+        {
+          etc."aporia/config".text =
+            (lib.optionalString (cfg.settings.ascii.text != null) ''
+              # Ascii is the name of the ascii file to use
+              ascii = ${cfg.settings.ascii.name}
+            '')
+            + ''
+              # The size of the box in the top left.
+              # Warning: values lower than 35 will not display properly.
+              box_width = ${builtins.toString cfg.settings.box-width}
+
+              # The shutdown and reboot commands to use
+              shutdown_command = ${cfg.settings.commands.shutdown}
+              reboot_command = ${cfg.settings.commands.reboot}
+
+              # The paths to search for desktop files
+              xsessions_path = "${session-prefix}/share/xsessions
+              wayland_sessions_path = ${session-prefix}/share/wayland-sessions
+            '';
+
+          pathsToLink = [ "/share/aporia" ];
+          systemPackages = [ cfg.package ];
+        }
+      )
       (lib.mkIf (cfg.settings.ascii.text != null) {
         etc."aporia/${cfg.settings.ascii.name}.ascii".text = cfg.settings.ascii.text;
       })
@@ -89,7 +100,7 @@ in {
         execCmd = "exec /run/current-system/sw/bin/aporia";
       };
 
-     xserver = lib.mkIf config.services.xserver.enable {
+      xserver = lib.mkIf config.services.xserver.enable {
         tty = null;
         display = null;
       };
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index be5a2682fa02..d5fccf57b347 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -257,7 +257,12 @@ in
         dmConf = config.services.xserver.displayManager;
         noDmUsed =
           !(
-            dmConf.gdm.enable || cfg.sddm.enable || dmConf.xpra.enable || dmConf.lightdm.enable || cfg.ly.enable || cfg.aporia.enable
+            dmConf.gdm.enable
+            || cfg.sddm.enable
+            || dmConf.xpra.enable
+            || dmConf.lightdm.enable
+            || cfg.ly.enable
+            || cfg.aporia.enable
           );
       in
       lib.mkIf noDmUsed (lib.mkDefault false);
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 94656b9fe0b0..321f2ceb059f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -177,6 +177,7 @@ in {
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
   apcupsd = runTest ./apcupsd.nix;
   apfs = runTest ./apfs.nix;
+  aporia = import ./aporia { inherit runTestOn; };
   appliance-repart-image = runTest ./appliance-repart-image.nix;
   appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
   apparmor = runTest ./apparmor;
diff --git a/nixos/tests/aporia/default.nix b/nixos/tests/aporia/default.nix
new file mode 100644
index 000000000000..6aec27e68e89
--- /dev/null
+++ b/nixos/tests/aporia/default.nix
@@ -0,0 +1,5 @@
+{ runTestOn }:
+{
+  x11 = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./x11.nix;
+  wayland = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./wayland.nix;
+}
diff --git a/nixos/tests/aporia/wayland.nix b/nixos/tests/aporia/wayland.nix
new file mode 100644
index 000000000000..3752d04ca40a
--- /dev/null
+++ b/nixos/tests/aporia/wayland.nix
@@ -0,0 +1,43 @@
+{ ... }:
+{
+  name = "aporia-wayland";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [ ../common/user-account.nix ];
+
+      environment.etc."aporia/qtile.wayland" = {
+        text = "qtile start -b wayland";
+        mode = "755";
+      };
+
+      services = {
+        displayManager.aporia.enable = true;
+
+        seatd.enable = true;
+        xserver.windowManager.qtile.enable = true;
+      };
+
+      users.users.alice.extraGroups = [ "seat" ];
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+    in
+    ''
+      start_all()
+      machine.wait_until_tty_matches("1", "password:")
+      machine.sleep(1)
+      machine.screenshot("tty")
+      machine.send_key("ret")
+      machine.send_chars("alice")
+      machine.send_key("ret")
+      machine.send_chars("${user.password}")
+      machine.send_key("ret")
+      machine.sleep(5) # wayland do not support wait_for_window
+      machine.screenshot("qtile")
+    '';
+}
diff --git a/nixos/tests/aporia/x11.nix b/nixos/tests/aporia/x11.nix
new file mode 100644
index 000000000000..b6fe333ac4c1
--- /dev/null
+++ b/nixos/tests/aporia/x11.nix
@@ -0,0 +1,70 @@
+{ ... }:
+{
+  name = "aporia-x11";
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      default-ascii-art = pkgs.fetchurl {
+        url = "https://raw.githubusercontent.com/Lunarmagpie/aporia/main/examples/luna.ascii";
+        hash = "sha256-9niyJnW48SBnM5jumpVvSBJy0kVvTgE4K45fIWZZ3VA=";
+      };
+    in
+    {
+      imports = [ ../common/user-account.nix ];
+
+      environment.etc."aporia/qtile.x11" = {
+        text = "qtile start";
+        mode = "755";
+      };
+
+      users.users.alice.extraGroups = [ "seat" ];
+
+      services = {
+        displayManager = {
+          aporia = {
+            enable = true;
+            settings.ascii = {
+              name = "luna";
+              text = (builtins.readFile default-ascii-art);
+            };
+          };
+          defaultSession = "none+qtile";
+        };
+
+        seatd.enable = true;
+        xserver = {
+          enable = true;
+          windowManager.qtile.enable = true;
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+    in
+    ''
+      start_all()
+
+      with subtest("ensure aporia starts"):
+          machine.wait_until_tty_matches("1", "password:")
+          machine.sleep(1)
+          machine.screenshot("tty")
+
+      with subtest("ensure we can login"):
+          machine.send_key("ret")
+          machine.send_chars("alice")
+          machine.send_key("ret")
+          machine.send_chars("${user.password}")
+          machine.send_key("ret")
+
+      with subtest("ensure x starts"):
+          # machine.wait_for_x()
+          # machine.wait_for_file("/home/alice/.Xauthority")
+          # machine.succeed("xauth merge ~alice/.Xauthority")
+          for i in range(50):
+            machine.screenshot(f"qtile-{i}")
+    '';
+}
