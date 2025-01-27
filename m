From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.lomiri: Unify python function definitions, fix on weaker hardware
Date: Mon, 27 Jan 2025 08:41:57 +0000
Message-ID: <377247.patch.500d48c7fdd1@nixpkgs.nixlore.dev>
In-Reply-To: <377247@nixpkgs.nixlore.dev>
References: <377247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377247/commits/500d48c7fdd18be482a4814d1b4d61f612c0a366
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Set wallpaper (where it doesn't cause issues) to simplify image for OCR
- Raise sleep before OCR to 30 (fixes OCR on my local aarch64 hardware? maybe being overloaded...)
---
 nixos/tests/lomiri.nix | 260 ++++++++++++++++++++++-------------------
 1 file changed, 137 insertions(+), 123 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 4e400ccf121e..8227da8ef511 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -5,6 +5,10 @@ let
   description = "Alice Foobar";
   password = "foobar";
 
+  wallpaperName = "wallpaper.jpg";
+  # In case it ever shows up in the VM, we could OCR for it instead
+  wallpaperText = "Lorem ipsum";
+
   # tmpfiles setup to make OCRing on terminal output more reliable
   terminalOcrTmpfilesSetup =
     {
@@ -50,6 +54,112 @@ let
       "${confBase}/terminal.ubports/customized.colorscheme".L.argument = "${terminalColors}";
       "${confBase}/terminal.ubports/terminal.ubports.conf".L.argument = "${terminalConfig}";
     };
+
+  wallpaperFile =
+    pkgs:
+    pkgs.runCommand wallpaperName
+      {
+        nativeBuildInputs = with pkgs; [
+          (imagemagick.override { ghostscriptSupport = true; }) # produce OCR-able image
+        ];
+      }
+      ''
+        magick -size 640x480 canvas:white -pointsize 30 -fill black -annotate +100+100 '${wallpaperText}' $out
+      '';
+  # gsettings tool with access to wallpaper schema
+  lomiri-gsettings =
+    pkgs:
+    pkgs.stdenv.mkDerivation {
+      name = "lomiri-gsettings";
+      dontUnpack = true;
+      nativeBuildInputs = with pkgs; [
+        glib
+        wrapGAppsHook3
+      ];
+      buildInputs = with pkgs; [
+        # Not using the Lomiri-namespaced setting yet
+        # lomiri.lomiri-schemas
+        gsettings-desktop-schemas
+      ];
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out/bin
+        ln -s ${pkgs.lib.getExe' pkgs.glib "gsettings"} $out/bin/lomiri-gsettings
+        runHook postInstall
+      '';
+    };
+  setLomiriWallpaperService =
+    pkgs:
+    let
+      lomiriServices = [
+        "lomiri.service"
+        "lomiri-full-greeter.service"
+        "lomiri-full-shell.service"
+        "lomiri-greeter.service"
+        "lomiri-shell.service"
+      ];
+    in
+    rec {
+      description = "Set Lomiri wallpaper to something OCR-able";
+      wantedBy = lomiriServices;
+      before = lomiriServices;
+      serviceConfig = {
+        Type = "oneshot";
+        # Not using the Lomiri-namespaed settings yet
+        # ExecStart = "${lomiri-gsettings pkgs}/bin/lomiri-gsettings set com.lomiri.Shell background-picture-uri file://${wallpaperFile pkgs}";
+        ExecStart = "${lomiri-gsettings pkgs}/bin/lomiri-gsettings set org.gnome.desktop.background picture-uri file://${wallpaperFile pkgs}";
+      };
+    };
+
+  sharedTestFunctions = ''
+    def wait_for_text(text):
+      """
+      Wait for on-screen text, and try to optimise retry count for slow hardware.
+      """
+
+      machine.sleep(30)
+      machine.wait_for_text(text)
+
+    def toggle_maximise():
+      """
+      Maximise the current window.
+      """
+
+      machine.send_key("ctrl-meta_l-up")
+
+      # For some reason, Lomiri in these VM tests very frequently opens the starter menu a few seconds after sending the above.
+      # Because this isn't 100% reproducible all the time, and there is no command to await when OCR doesn't pick up some text,
+      # the best we can do is send some Escape input after waiting some arbitrary time and hope that it works out fine.
+      machine.sleep(5)
+      machine.send_key("esc")
+      machine.sleep(5)
+
+    def mouse_click(xpos, ypos):
+      """
+      Move the mouse to a screen location and hit left-click.
+      """
+
+      # Need to reset to top-left, --absolute doesn't work?
+      machine.execute("ydotool mousemove -- -10000 -10000")
+      machine.sleep(2)
+
+      # Move
+      machine.execute(f"ydotool mousemove -- {xpos} {ypos}")
+      machine.sleep(2)
+
+      # Click (C0 - left button: down & up)
+      machine.execute("ydotool click 0xC0")
+      machine.sleep(2)
+
+    def open_starter():
+      """
+      Open the starter, and ensure it's opened.
+      """
+
+      # Using the keybind has a chance of instantly closing the menu again? Just click the button
+      mouse_click(20, 30)
+
+  '';
 in
 {
   greeter = makeTest (
@@ -85,14 +195,8 @@ in
 
       testScript =
         { nodes, ... }:
-        ''
-          def wait_for_text(text):
-              """
-              Wait for on-screen text, and try to optimise retry count for slow hardware.
-              """
-              machine.sleep(10)
-              machine.wait_for_text(text)
-
+        sharedTestFunctions
+        + ''
           start_all()
           machine.wait_for_unit("multi-user.target")
 
@@ -157,7 +261,7 @@ in
 
           environment = {
             # Help with OCR
-            etc."xdg/alacritty/alacritty.yml".text = lib.generators.toYAML { } {
+            etc."xdg/alacritty/alacritty.toml".source = (pkgs.formats.toml { }).generate "alacritty.toml" {
               font = rec {
                 normal.family = "Inconsolata";
                 bold.family = normal.family;
@@ -176,6 +280,8 @@ in
               };
             };
 
+            etc."${wallpaperName}".source = wallpaperFile pkgs;
+
             systemPackages = with pkgs; [
               # Forcing alacritty to run as an X11 app when opened from the starter menu
               (symlinkJoin {
@@ -200,45 +306,16 @@ in
           systemd.tmpfiles.settings = {
             "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
           };
+
+          systemd.user.services.set-lomiri-wallpaper = setLomiriWallpaperService pkgs;
         };
 
       enableOCR = true;
 
       testScript =
         { nodes, ... }:
-        ''
-          def wait_for_text(text):
-              """
-              Wait for on-screen text, and try to optimise retry count for slow hardware.
-              """
-              machine.sleep(10)
-              machine.wait_for_text(text)
-
-          def mouse_click(xpos, ypos):
-              """
-              Move the mouse to a screen location and hit left-click.
-              """
-
-              # Need to reset to top-left, --absolute doesn't work?
-              machine.execute("ydotool mousemove -- -10000 -10000")
-              machine.sleep(2)
-
-              # Move
-              machine.execute(f"ydotool mousemove -- {xpos} {ypos}")
-              machine.sleep(2)
-
-              # Click (C0 - left button: down & up)
-              machine.execute("ydotool click 0xC0")
-              machine.sleep(2)
-
-          def open_starter():
-              """
-              Open the starter, and ensure it's opened.
-              """
-
-              # Using the keybind has a chance of instantly closing the menu again? Just click the button
-              mouse_click(20, 30)
-
+        sharedTestFunctions
+        + ''
           start_all()
           machine.wait_for_unit("multi-user.target")
 
@@ -364,6 +441,8 @@ in
               };
             };
 
+            etc."${wallpaperName}".source = wallpaperFile pkgs;
+
             variables = {
               # So we can test what lomiri-content-hub is working behind the scenes
               LOMIRI_CONTENT_HUB_LOGGING_LEVEL = "2";
@@ -379,58 +458,16 @@ in
           systemd.tmpfiles.settings = {
             "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
           };
+
+          systemd.user.services.set-lomiri-wallpaper = setLomiriWallpaperService pkgs;
         };
 
       enableOCR = true;
 
       testScript =
         { nodes, ... }:
-        ''
-          def wait_for_text(text):
-              """
-              Wait for on-screen text, and try to optimise retry count for slow hardware.
-              """
-              machine.sleep(10)
-              machine.wait_for_text(text)
-
-          def toggle_maximise():
-              """
-              Maximise the current window.
-              """
-              machine.send_key("ctrl-meta_l-up")
-
-              # For some reason, Lomiri in these VM tests very frequently opens the starter menu a few seconds after sending the above.
-              # Because this isn't 100% reproducible all the time, and there is no command to await when OCR doesn't pick up some text,
-              # the best we can do is send some Escape input after waiting some arbitrary time and hope that it works out fine.
-              machine.sleep(5)
-              machine.send_key("esc")
-              machine.sleep(5)
-
-          def mouse_click(xpos, ypos):
-              """
-              Move the mouse to a screen location and hit left-click.
-              """
-
-              # Need to reset to top-left, --absolute doesn't work?
-              machine.execute("ydotool mousemove -- -10000 -10000")
-              machine.sleep(2)
-
-              # Move
-              machine.execute(f"ydotool mousemove -- {xpos} {ypos}")
-              machine.sleep(2)
-
-              # Click (C0 - left button: down & up)
-              machine.execute("ydotool click 0xC0")
-              machine.sleep(2)
-
-          def open_starter():
-              """
-              Open the starter, and ensure it's opened.
-              """
-
-              # Using the keybind has a chance of instantly closing the menu again? Just click the button
-              mouse_click(20, 30)
-
+        sharedTestFunctions
+        + ''
           start_all()
           machine.wait_for_unit("multi-user.target")
 
@@ -564,37 +601,16 @@ in
           fonts.packages = [ pkgs.inconsolata ];
 
           environment.systemPackages = with pkgs; [ qt5.qttools ];
+
+          # Not setting wallpaper, as it breaks indicator OCR(?)
         };
 
       enableOCR = true;
 
       testScript =
         { nodes, ... }:
-        ''
-          def wait_for_text(text):
-              """
-              Wait for on-screen text, and try to optimise retry count for slow hardware.
-              """
-              machine.sleep(10)
-              machine.wait_for_text(text)
-
-          def mouse_click(xpos, ypos):
-              """
-              Move the mouse to a screen location and hit left-click.
-              """
-
-              # Need to reset to top-left, --absolute doesn't work?
-              machine.execute("ydotool mousemove -- -10000 -10000")
-              machine.sleep(2)
-
-              # Move
-              machine.execute(f"ydotool mousemove -- {xpos} {ypos}")
-              machine.sleep(2)
-
-              # Click (C0 - left button: down & up)
-              machine.execute("ydotool click 0xC0")
-              machine.sleep(2)
-
+        sharedTestFunctions
+        + ''
           start_all()
           machine.wait_for_unit("multi-user.target")
 
@@ -706,6 +722,10 @@ in
               "us"
             ];
 
+            environment.etc."${wallpaperName}".source = wallpaperFile pkgs;
+
+            systemd.user.services.set-lomiri-wallpaper = setLomiriWallpaperService pkgs;
+
             # Help with OCR
             systemd.tmpfiles.settings = {
               "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
@@ -716,14 +736,8 @@ in
 
         testScript =
           { nodes, ... }:
-          ''
-            def wait_for_text(text):
-                """
-                Wait for on-screen text, and try to optimise retry count for slow hardware.
-                """
-                machine.sleep(10)
-                machine.wait_for_text(text)
-
+          sharedTestFunctions
+          + ''
             start_all()
             machine.wait_for_unit("multi-user.target")
 
@@ -758,7 +772,7 @@ in
                 machine.screenshot("terminal_opens")
 
                 machine.send_chars("touch ${pwInput}\n")
-                machine.wait_for_file("/home/alice/${pwOutput}", 10)
+                machine.wait_for_file("/home/alice/${pwOutput}", 90)
 
                 # Issues with this keybind: input leaks to focused surface, may open launcher
                 # Don't have the keyboard indicator to handle this better
@@ -782,7 +796,7 @@ in
                 machine.send_key("backspace")
 
                 machine.send_chars("touch ${pwInput}\n")
-                machine.wait_for_file("/home/alice/${pwInput}", 10)
+                machine.wait_for_file("/home/alice/${pwInput}", 90)
 
                 machine.send_key("alt-f4")
           '';
