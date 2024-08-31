From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/plotinus: fix build
Date: Sat, 31 Aug 2024 21:34:30 +0000
Message-ID: <338686.patch.506d9f0416f0@nixpkgs.nixlore.dev>
In-Reply-To: <338686@nixpkgs.nixlore.dev>
References: <338686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338686/commits/506d9f0416f06fb6afe265f6d260a86dbcaf7cc7
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change tested app from gnome-calculator to gnome-pomodoro as plotinus
only works on gtk3 apps
- change screenshot result to one that shows popup from plotinus
instead of preferences window
- add 2 minute timeouts waiting for windows
- add 10 minute timeout for full test
---
 nixos/tests/plotinus.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/plotinus.nix b/nixos/tests/plotinus.nix
index 5c52abf9c720..2bb2b705eb7e 100644
--- a/nixos/tests/plotinus.nix
+++ b/nixos/tests/plotinus.nix
@@ -2,6 +2,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   name = "plotinus";
   meta = {
     maintainers = pkgs.plotinus.meta.maintainers;
+    timeout = 600;
   };
 
   nodes.machine =
@@ -9,20 +10,23 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     { imports = [ ./common/x11.nix ];
       programs.plotinus.enable = true;
-      environment.systemPackages = [ pkgs.gnome-calculator pkgs.xdotool ];
+      environment.systemPackages = [
+        pkgs.gnome-pomodoro
+        pkgs.xdotool
+      ];
     };
 
   testScript = ''
     machine.wait_for_x()
-    machine.succeed("gnome-calculator >&2 &")
-    machine.wait_for_window("gnome-calculator")
+    machine.succeed("gnome-pomodoro >&2 &")
+    machine.wait_for_window("Pomodoro", timeout=120)
     machine.succeed(
-        "xdotool search --sync --onlyvisible --class gnome-calculator "
+        "xdotool search --sync --onlyvisible --class gnome-pomodoro "
         + "windowfocus --sync key --clearmodifiers --delay 1 'ctrl+shift+p'"
     )
     machine.sleep(5)  # wait for the popup
+    machine.screenshot("popup")
     machine.succeed("xdotool key --delay 100 p r e f e r e n c e s Return")
-    machine.wait_for_window("Preferences")
-    machine.screenshot("screen")
+    machine.wait_for_window("Preferences", timeout=120)
   '';
 })
