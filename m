From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tests/lomiri-camera-app: init
Date: Wed, 31 Jul 2024 11:59:41 +0000
Message-ID: <331273.patch.303b5baac612@nixpkgs.nixlore.dev>
In-Reply-To: <331273@nixpkgs.nixlore.dev>
References: <331273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331273/commits/303b5baac612ac834b73e68ae21e0a28b4cece9a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b45fe2e63c7188c6fd92cebd84c9451b34aadedc)
---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/lomiri-camera-app.nix             | 135 ++++++++++++++++++
 .../lomiri-camera-app/default.nix             |   2 +
 3 files changed, 138 insertions(+)
 create mode 100644 nixos/tests/lomiri-camera-app.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 08f67d16b5c5..d59ca36f0c07 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -518,6 +518,7 @@ in {
   #logstash = handleTest ./logstash.nix {};
   lomiri = handleTest ./lomiri.nix {};
   lomiri-calculator-app = runTest ./lomiri-calculator-app.nix;
+  lomiri-camera-app = runTest ./lomiri-camera-app.nix;
   lomiri-clock-app = runTest ./lomiri-clock-app.nix;
   lomiri-filemanager-app = runTest ./lomiri-filemanager-app.nix;
   lomiri-system-settings = handleTest ./lomiri-system-settings.nix {};
diff --git a/nixos/tests/lomiri-camera-app.nix b/nixos/tests/lomiri-camera-app.nix
new file mode 100644
index 000000000000..ccd53a37135b
--- /dev/null
+++ b/nixos/tests/lomiri-camera-app.nix
@@ -0,0 +1,135 @@
+{ lib, ... }:
+{
+  name = "lomiri-camera-app-standalone";
+  meta.maintainers = lib.teams.lomiri.members;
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
+            feh # view photo result
+            ffmpeg # fake webcam stream
+            gnome-text-editor # somewhere to paste QR result
+            (imagemagick.override { ghostscriptSupport = true; }) # add label for OCR
+            qrtool # generate QR code
+            xdotool # clicking on QR button
+          ]
+          ++ (with pkgs.lomiri; [
+            suru-icon-theme
+            lomiri-camera-app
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
+
+      # Fake camera
+      boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
+    };
+
+  enableOCR = true;
+
+  testScript =
+    let
+      qrLabel = "Image";
+      qrContent = "Test";
+    in
+    ''
+      machine.wait_for_x()
+
+      with subtest("lomiri camera launches"):
+          machine.succeed("lomiri-camera-app >&2 &")
+          machine.wait_for_text("Cannot access")
+          machine.screenshot("lomiri-camera_open")
+
+      machine.succeed("pkill -f lomiri-camera-app")
+
+      # Setup fake v4l2 camera
+      machine.succeed("modprobe v4l2loopback video_nr=10 card_label=Video-Loopback exclusive_caps=1")
+      machine.succeed("qrtool encode '${qrContent}' -s 20 -m 10 > qr.png")
+      # Horizontal flip, add text, flip back. Camera displays image mirrored, so need reversed text for OCR
+      machine.succeed("magick qr.png -flop -pointsize 70 -fill black -annotate +100+100 '${qrLabel}' -flop output.png")
+      machine.succeed("ffmpeg -re -loop 1 -i output.png -vf format=yuv420p -f v4l2 /dev/video10 -loglevel fatal >&2 &")
+
+      with subtest("lomiri camera uses camera"):
+          machine.succeed("lomiri-camera-app >&2 &")
+          machine.wait_for_text("${qrLabel}")
+          machine.screenshot("lomiri-camera_feed")
+
+          machine.succeed("xdotool mousemove 320 610 click 1") # take photo
+          machine.wait_until_succeeds("find /root/Pictures/camera.ubports -name '*.jpg'")
+
+          # Check that the image is correct
+          machine.send_key("ctrl-alt-right")
+          machine.succeed("magick /root/Pictures/camera.ubports/IMG_00000001.jpg -flop photo_flip.png")
+          machine.succeed("feh photo_flip.png >&2 &")
+          machine.wait_for_text("${qrLabel}")
+          machine.screenshot("lomiri-camera_photo")
+
+      machine.succeed("pkill -f feh")
+      machine.send_key("ctrl-alt-left")
+      machine.succeed("pkill -f lomiri-camera-app")
+
+      with subtest("lomiri barcode scanner uses camera"):
+          machine.succeed("lomiri-camera-app --mode=barcode-reader >&2 &")
+          machine.wait_for_text("${qrLabel}")
+          machine.succeed("xdotool mousemove 320 610 click 1") # open up QR decode result
+
+          # OCR is struggling to recognise the text. Click the clipboard button and paste the result somewhere else
+          machine.sleep(5)
+          machine.screenshot("lomiri-barcode_decode")
+          machine.succeed("xdotool mousemove 350 530 click 1")
+          machine.sleep(5)
+
+          # Need to make a new window without closing camera app, otherwise clipboard content gets lost?
+          machine.send_key("ctrl-alt-right")
+          machine.succeed("gnome-text-editor >&2 &")
+          machine.wait_for_text("New")
+
+          # Font size up to help with OCR
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+          machine.send_key("ctrl-kp_add")
+
+          machine.send_key("ctrl-v")
+          machine.wait_for_text("${qrContent}")
+
+      machine.succeed("pkill -f gnome-text-editor")
+      machine.send_key("ctrl-alt-left")
+      machine.succeed("pkill -f lomiri-camera-app")
+
+      with subtest("lomiri camera localisation works"):
+          machine.succeed("env LANG=de_DE.UTF-8 lomiri-camera-app >&2 &")
+          machine.wait_for_text("Kamera")
+          machine.screenshot("lomiri-camera_localised")
+    '';
+}
diff --git a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
index 70672b67095a..34abc5d808ee 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   fetchpatch,
   gitUpdater,
+  nixosTests,
   cmake,
   content-hub,
   exiv2,
@@ -214,6 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    tests.vm = nixosTests.lomiri-camera-app;
     updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
