From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] nixosTests.xfce-wayland: migrate to runTest
Date: Fri, 14 Mar 2025 22:39:55 +0000
Message-ID: <389964.patch.93e131345f30@nixpkgs.nixlore.dev>
In-Reply-To: <389964@nixpkgs.nixlore.dev>
References: <389964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389964/commits/93e131345f30aece0d377bd766d34068f259e4f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix    |   2 +-
 nixos/tests/xfce-wayland.nix | 111 +++++++++++++++++------------------
 2 files changed, 55 insertions(+), 58 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 17252dbae27b..a6feb52070fa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1288,7 +1288,7 @@ in {
   xandikos = handleTest ./xandikos.nix {};
   xautolock = handleTest ./xautolock.nix {};
   xfce = handleTest ./xfce.nix {};
-  xfce-wayland = handleTest ./xfce-wayland.nix {};
+  xfce-wayland = runTest ./xfce-wayland.nix;
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
   xpadneo = runTest ./xpadneo.nix;
diff --git a/nixos/tests/xfce-wayland.nix b/nixos/tests/xfce-wayland.nix
index f81ec563e7a6..17defe1b4d26 100644
--- a/nixos/tests/xfce-wayland.nix
+++ b/nixos/tests/xfce-wayland.nix
@@ -1,71 +1,68 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "xfce-wayland";
+{
+  name = "xfce-wayland";
 
-    nodes.machine =
-      { pkgs, ... }:
+  nodes.machine =
+    { pkgs, ... }:
 
-      {
-        imports = [
-          ./common/user-account.nix
-        ];
+    {
+      imports = [
+        ./common/user-account.nix
+      ];
 
-        services.xserver.enable = true;
-        services.xserver.displayManager.lightdm.enable = true;
-        services.displayManager = {
-          defaultSession = "xfce-wayland";
-          autoLogin = {
-            enable = true;
-            user = "alice";
-          };
+      services.xserver.enable = true;
+      services.xserver.displayManager.lightdm.enable = true;
+      services.displayManager = {
+        defaultSession = "xfce-wayland";
+        autoLogin = {
+          enable = true;
+          user = "alice";
         };
-
-        services.xserver.desktopManager.xfce.enable = true;
-        services.xserver.desktopManager.xfce.enableWaylandSession = true;
-        environment.systemPackages = [ pkgs.wlrctl ];
       };
 
-    enableOCR = true;
+      services.xserver.desktopManager.xfce.enable = true;
+      services.xserver.desktopManager.xfce.enableWaylandSession = true;
+      environment.systemPackages = [ pkgs.wlrctl ];
+    };
+
+  enableOCR = true;
 
-    testScript =
-      { nodes, ... }:
-      let
-        user = nodes.machine.users.users.alice;
-        rtdir = "XDG_RUNTIME_DIR=/run/user/${toString user.uid}";
-      in
-      ''
-        machine.wait_for_unit("display-manager.service")
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+      rtdir = "XDG_RUNTIME_DIR=/run/user/${toString user.uid}";
+    in
+    ''
+      machine.wait_for_unit("display-manager.service")
 
-        with subtest("Wait for Wayland server"):
-          machine.wait_for_file("/run/user/${toString user.uid}/wayland-0")
+      with subtest("Wait for Wayland server"):
+        machine.wait_for_file("/run/user/${toString user.uid}/wayland-0")
 
-        with subtest("Check that logging in has given the user ownership of devices"):
-          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
+      with subtest("Check that logging in has given the user ownership of devices"):
+        machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
 
-        with subtest("Check if Xfce components actually start"):
-          for p in ["labwc", "xfdesktop", "xfce4-notifyd", "xfconfd", "xfce4-panel"]:
-            machine.wait_until_succeeds(f"pgrep {p}")
+      with subtest("Check if Xfce components actually start"):
+        for p in ["labwc", "xfdesktop", "xfce4-notifyd", "xfconfd", "xfce4-panel"]:
+          machine.wait_until_succeeds(f"pgrep {p}")
 
-        with subtest("Open Xfce terminal"):
-          machine.succeed("su - ${user.name} -c '${rtdir} xfce4-terminal >&2 &'")
-          machine.wait_until_succeeds("su - ${user.name} -c '${rtdir} wlrctl toplevel list | grep xfce4-terminal'")
+      with subtest("Open Xfce terminal"):
+        machine.succeed("su - ${user.name} -c '${rtdir} xfce4-terminal >&2 &'")
+        machine.wait_until_succeeds("su - ${user.name} -c '${rtdir} wlrctl toplevel list | grep xfce4-terminal'")
 
-        with subtest("Open Thunar"):
-          machine.succeed("su - ${user.name} -c '${rtdir} thunar >&2 &'")
-          machine.wait_until_succeeds("su - ${user.name} -c '${rtdir} wlrctl toplevel list | grep Thunar'")
-          machine.wait_for_text('(Pictures|Public|Templates|Videos)')
+      with subtest("Open Thunar"):
+        machine.succeed("su - ${user.name} -c '${rtdir} thunar >&2 &'")
+        machine.wait_until_succeeds("su - ${user.name} -c '${rtdir} wlrctl toplevel list | grep Thunar'")
+        machine.wait_for_text('(Pictures|Public|Templates|Videos)')
 
-        with subtest("Check if various environment variables are set"):
-          cmd = "xargs --null --max-args=1 echo < /proc/$(pgrep -xf xfce4-panel)/environ"
-          machine.succeed(f"{cmd} | grep 'XDG_SESSION_TYPE' | grep 'wayland'")
-          machine.succeed(f"{cmd} | grep 'XFCE4_SESSION_COMPOSITOR' | grep 'labwc'")
-          machine.succeed(f"{cmd} | grep 'XDG_CURRENT_DESKTOP' | grep 'XFCE'")
+      with subtest("Check if various environment variables are set"):
+        cmd = "xargs --null --max-args=1 echo < /proc/$(pgrep -xf xfce4-panel)/environ"
+        machine.succeed(f"{cmd} | grep 'XDG_SESSION_TYPE' | grep 'wayland'")
+        machine.succeed(f"{cmd} | grep 'XFCE4_SESSION_COMPOSITOR' | grep 'labwc'")
+        machine.succeed(f"{cmd} | grep 'XDG_CURRENT_DESKTOP' | grep 'XFCE'")
 
-        with subtest("Check if any coredumps are found"):
-          machine.succeed("(coredumpctl --json=short 2>&1 || true) | grep 'No coredumps found'")
-          machine.sleep(10)
-          machine.screenshot("screen")
-      '';
-  }
-)
+      with subtest("Check if any coredumps are found"):
+        machine.succeed("(coredumpctl --json=short 2>&1 || true) | grep 'No coredumps found'")
+        machine.sleep(10)
+        machine.screenshot("screen")
+    '';
+}
