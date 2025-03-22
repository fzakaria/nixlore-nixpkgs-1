From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.miriway: Migrate to runTest
Date: Sat, 22 Mar 2025 14:51:21 +0000
Message-ID: <392112.patch.de76a1e8524a@nixpkgs.nixlore.dev>
In-Reply-To: <392112@nixpkgs.nixlore.dev>
References: <392112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392112/commits/de76a1e8524a2ace49db66776fdfae16bcf80108
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/miriway.nix   | 260 +++++++++++++++++++-------------------
 2 files changed, 130 insertions(+), 132 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2884fdc09d32..e2864ac0457c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -706,7 +706,7 @@ in {
   miniflux = handleTest ./miniflux.nix {};
   minio = handleTest ./minio.nix {};
   miracle-wm = runTest ./miracle-wm.nix;
-  miriway = handleTest ./miriway.nix {};
+  miriway = runTest ./miriway.nix;
   misc = handleTest ./misc.nix {};
   misskey = handleTest ./misskey.nix {};
   mjolnir = handleTest ./matrix/mjolnir.nix {};
diff --git a/nixos/tests/miriway.nix b/nixos/tests/miriway.nix
index 012def1c4510..0835fa5dc89b 100644
--- a/nixos/tests/miriway.nix
+++ b/nixos/tests/miriway.nix
@@ -1,148 +1,146 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "miriway";
-
-    meta = {
-      maintainers = with lib.maintainers; [ OPNA2608 ];
-    };
-
-    nodes.machine =
-      { config, ... }:
-      {
-        imports = [
-          ./common/auto.nix
-          ./common/user-account.nix
-        ];
-
-        # Seems to very rarely get interrupted by oom-killer
-        virtualisation.memorySize = 2047;
+{ pkgs, lib, ... }:
+{
+  name = "miriway";
+
+  meta = {
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+
+  nodes.machine =
+    { config, ... }:
+    {
+      imports = [
+        ./common/auto.nix
+        ./common/user-account.nix
+      ];
+
+      # Seems to very rarely get interrupted by oom-killer
+      virtualisation.memorySize = 2047;
+
+      test-support.displayManager.auto = {
+        enable = true;
+        user = "alice";
+      };
 
-        test-support.displayManager.auto = {
-          enable = true;
-          user = "alice";
-        };
+      programs.ydotool.enable = true;
 
-        programs.ydotool.enable = true;
+      services.xserver.enable = true;
+      services.displayManager.defaultSession = lib.mkForce "miriway";
 
-        services.xserver.enable = true;
-        services.displayManager.defaultSession = lib.mkForce "miriway";
+      programs.miriway = {
+        enable = true;
+        config = ''
+          add-wayland-extensions=all
+          enable-x11=
 
-        programs.miriway = {
-          enable = true;
-          config = ''
-            add-wayland-extensions=all
-            enable-x11=
+          ctrl-alt=t:foot --maximized
+          ctrl-alt=a:env WINIT_UNIX_BACKEND=x11 WAYLAND_DISPLAY= alacritty --option window.startup_mode=\"maximized\"
 
-            ctrl-alt=t:foot --maximized
-            ctrl-alt=a:env WINIT_UNIX_BACKEND=x11 WAYLAND_DISPLAY= alacritty --option window.startup_mode=\"maximized\"
+          shell-component=dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY
 
-            shell-component=dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY
+          shell-component=foot --maximized
+        '';
+      };
 
-            shell-component=foot --maximized
-          '';
+      environment = {
+        shellAliases = {
+          test-wayland = "wayland-info | tee /tmp/test-wayland.out && touch /tmp/test-wayland-exit-ok";
+          test-x11 = "glinfo | tee /tmp/test-x11.out && touch /tmp/test-x11-exit-ok";
         };
 
-        environment = {
-          shellAliases = {
-            test-wayland = "wayland-info | tee /tmp/test-wayland.out && touch /tmp/test-wayland-exit-ok";
-            test-x11 = "glinfo | tee /tmp/test-x11.out && touch /tmp/test-x11-exit-ok";
-          };
+        systemPackages = with pkgs; [
+          mesa-demos
+          wayland-utils
+          foot
+          alacritty
+        ];
 
-          systemPackages = with pkgs; [
-            mesa-demos
-            wayland-utils
-            foot
-            alacritty
-          ];
-
-          # To help with OCR
-          etc."xdg/foot/foot.ini".source = (pkgs.formats.ini { }).generate "foot.ini" {
-            main = {
-              font = "inconsolata:size=16";
-            };
-            colors = rec {
-              foreground = "000000";
-              background = "ffffff";
-              regular2 = foreground;
-            };
+        # To help with OCR
+        etc."xdg/foot/foot.ini".source = (pkgs.formats.ini { }).generate "foot.ini" {
+          main = {
+            font = "inconsolata:size=16";
           };
-          etc."xdg/alacritty/alacritty.toml".source = (pkgs.formats.toml { }).generate "alacritty.toml" {
-            font = rec {
-              normal.family = "Inconsolata";
-              bold.family = normal.family;
-              italic.family = normal.family;
-              bold_italic.family = normal.family;
-              size = 16;
+          colors = rec {
+            foreground = "000000";
+            background = "ffffff";
+            regular2 = foreground;
+          };
+        };
+        etc."xdg/alacritty/alacritty.toml".source = (pkgs.formats.toml { }).generate "alacritty.toml" {
+          font = rec {
+            normal.family = "Inconsolata";
+            bold.family = normal.family;
+            italic.family = normal.family;
+            bold_italic.family = normal.family;
+            size = 16;
+          };
+          colors = rec {
+            primary = {
+              foreground = "0x000000";
+              background = "0xffffff";
             };
-            colors = rec {
-              primary = {
-                foreground = "0x000000";
-                background = "0xffffff";
-              };
-              normal = {
-                green = primary.foreground;
-              };
+            normal = {
+              green = primary.foreground;
             };
           };
         };
-
-        fonts.packages = [ pkgs.inconsolata ];
       };
 
-    enableOCR = true;
-
-    testScript =
-      { nodes, ... }:
-      ''
-        start_all()
-        machine.wait_for_unit("multi-user.target")
-
-        # Wait for Miriway to complete startup
-        machine.wait_for_file("/run/user/1000/wayland-0")
-        machine.succeed("pgrep miriway-shell")
-        machine.screenshot("miriway_launched")
-
-        # Test Wayland
-        # We let Miriway start the first terminal, as we might get stuck if it's not ready to process the first keybind
-        # machine.send_key("ctrl-alt-t")
-        machine.wait_for_text(r"(alice|machine)")
-        machine.send_chars("test-wayland\n")
-        machine.wait_for_file("/tmp/test-wayland-exit-ok")
-        machine.copy_from_vm("/tmp/test-wayland.out")
-        machine.screenshot("foot_wayland_info")
-
-        # please actually register that we want to close the window
-        machine.succeed("ydotool mousemove -- 10 10")
-        machine.sleep(3)
-
-        machine.send_chars("exit\n")
-
-        # please actually register that we want to close the window
-        machine.succeed("ydotool mousemove -- 10 10")
-        machine.sleep(3)
-
-        machine.wait_until_fails("pgrep foot")
-
-        # Test XWayland
-        machine.send_key("ctrl-alt-a")
-        machine.wait_for_text(r"(alice|machine)")
-        machine.send_chars("test-x11\n")
-        machine.wait_for_file("/tmp/test-x11-exit-ok")
-        machine.copy_from_vm("/tmp/test-x11.out")
-        machine.screenshot("alacritty_glinfo")
-
-        # please actually register that we want to close the window
-        machine.succeed("ydotool mousemove -- 10 10")
-        machine.sleep(3)
-
-        machine.send_chars("exit\n")
-
-        # please actually register that we want to close the window
-        machine.succeed("ydotool mousemove -- 10 10")
-        machine.sleep(3)
-
-        machine.wait_until_fails("pgrep alacritty")
-      '';
-  }
-)
+      fonts.packages = [ pkgs.inconsolata ];
+    };
+
+  enableOCR = true;
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+
+      # Wait for Miriway to complete startup
+      machine.wait_for_file("/run/user/1000/wayland-0")
+      machine.succeed("pgrep miriway-shell")
+      machine.screenshot("miriway_launched")
+
+      # Test Wayland
+      # We let Miriway start the first terminal, as we might get stuck if it's not ready to process the first keybind
+      # machine.send_key("ctrl-alt-t")
+      machine.wait_for_text(r"(alice|machine)")
+      machine.send_chars("test-wayland\n")
+      machine.wait_for_file("/tmp/test-wayland-exit-ok")
+      machine.copy_from_vm("/tmp/test-wayland.out")
+      machine.screenshot("foot_wayland_info")
+
+      # please actually register that we want to close the window
+      machine.succeed("ydotool mousemove -- 10 10")
+      machine.sleep(3)
+
+      machine.send_chars("exit\n")
+
+      # please actually register that we want to close the window
+      machine.succeed("ydotool mousemove -- 10 10")
+      machine.sleep(3)
+
+      machine.wait_until_fails("pgrep foot")
+
+      # Test XWayland
+      machine.send_key("ctrl-alt-a")
+      machine.wait_for_text(r"(alice|machine)")
+      machine.send_chars("test-x11\n")
+      machine.wait_for_file("/tmp/test-x11-exit-ok")
+      machine.copy_from_vm("/tmp/test-x11.out")
+      machine.screenshot("alacritty_glinfo")
+
+      # please actually register that we want to close the window
+      machine.succeed("ydotool mousemove -- 10 10")
+      machine.sleep(3)
+
+      machine.send_chars("exit\n")
+
+      # please actually register that we want to close the window
+      machine.succeed("ydotool mousemove -- 10 10")
+      machine.sleep(3)
+
+      machine.wait_until_fails("pgrep alacritty")
+    '';
+}
