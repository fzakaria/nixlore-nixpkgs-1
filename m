From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadps4: use eboot.bin instead
Date: Tue, 27 May 2025 09:01:01 +0000
Message-ID: <411331.patch.e1004c985bd7@nixpkgs.nixlore.dev>
In-Reply-To: <411331@nixpkgs.nixlore.dev>
References: <411331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411331/commits/e1004c985bd70ddad3ae89e9ed5461bb9b185756
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15a6e88a3a106863edb8344cc7ed35a0d61c3ab7)
---
 nixos/tests/shadps4.nix | 56 +++++++++++------------------------------
 1 file changed, 15 insertions(+), 41 deletions(-)

diff --git a/nixos/tests/shadps4.nix b/nixos/tests/shadps4.nix
index 71d056cf001b..b6ac6397a642 100644
--- a/nixos/tests/shadps4.nix
+++ b/nixos/tests/shadps4.nix
@@ -21,13 +21,16 @@
           in
           pkgs.runCommand "OpenOrbis-PNG-Sample"
             {
-              nativeBuildInputs = with pkgs; [ unzip ];
+              nativeBuildInputs = with pkgs; [
+                unzip
+                liborbispkg-pkgtool
+              ];
               meta.license = lib.licenses.gpl3Only;
             }
             ''
               unzip ${sample-packages} samples/IV0000-BREW00086_00-IPNGDRAWEX000000.pkg
-              mkdir $out
-              mv samples/IV0000-BREW00086_00-IPNGDRAWEX000000.pkg $out/OpenOrbis-PNG-Sample.pkg
+              mkdir -p $out/OpenOrbis-PNG-Sample
+              pkgtool pkg_extract samples/IV0000-BREW00086_00-IPNGDRAWEX000000.pkg $out/OpenOrbis-PNG-Sample
             '';
 
         systemPackages = with pkgs; [
@@ -90,53 +93,24 @@
         machine.wait_for_text("Play Time")
         machine.screenshot("0002-shadps4-started")
 
-    with subtest("installing example works"):
+    with subtest("running example works"):
+        # Ensure that chosen openorbis logo colour isn't present already
+        assert (
+            check_for_color(openorbisColor)(True) == False
+        ), "openorbisColor {} was present on the screen before we launched anything!".format(openorbisColor)
+
         machine.succeed("xdotool mousemove 20 30 click 1") # click on "File"
-        machine.wait_for_text("Install Packages")
+        machine.wait_for_text("Boot Game")
         machine.send_key("down")
         machine.send_key("ret")
 
         # Pick the PNG sample (hello world runs too, but text-only output is currently broken)
         machine.wait_for_text("Look in")
-        machine.send_chars("/etc/openorbis-sample-packages/OpenOrbis-PNG-Sample.pkg\n")
-
-        # Install to default dir
-        machine.wait_for_text("which directory")
-        machine.send_key("ret")
-
-        # Wait for installation getting done & return to main window
-        machine.wait_for_text("successfully installed")
-        machine.send_key("ret")
-
-        # Sample should now be listed
-        machine.wait_for_text("OpenOrbis PNG Sample")
-        machine.screenshot("0003-shadps4-sample-installed")
-
-    with subtest("emulation works-ish"):
-        # Ensure that selection colours isn't present already
-        assert (
-            check_for_color(selectionColor)(True) == False
-        ), "selectionColor {} was present on the screen before we selected anything!".format(selectionColor)
-
-        # Select first installed app
-        machine.succeed("xdotool mousemove 20 150 click 1")
-
-        # Waiting for selection to be confirmed
-        with machine.nested("Waiting for the screen to have selectionColor {} on it:".format(selectionColor)):
-            retry(check_for_color(selectionColor))
-
-        # Ensure that chosen openorbis logo colour isn't present already
-        assert (
-            check_for_color(openorbisColor)(True) == False
-        ), "openorbisColor {} was present on the screen before we selected anything!".format(openorbisColor)
-
-        # Click launch button
-        machine.succeed("xdotool mousemove 40 60 click 1")
-        machine.wait_for_console_text("Entering draw loop...")
+        machine.send_chars("/etc/openorbis-sample-packages/OpenOrbis-PNG-Sample/uroot/eboot.bin\n")
 
         # Look for logo
         with machine.nested("Waiting for the screen to have openorbisColor {} on it:".format(openorbisColor)):
             retry(check_for_color(openorbisColor))
-        machine.screenshot("0004-shadps4-sample-running")
+        machine.screenshot("0003-shadps4-sample-running")
   '';
 }
