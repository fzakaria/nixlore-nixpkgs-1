From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.musescore: handleTest -> runTest
Date: Tue, 08 Jul 2025 16:38:07 +0000
Message-ID: <423531.patch.7e1baf828c54@nixpkgs.nixlore.dev>
In-Reply-To: <423531@nixpkgs.nixlore.dev>
References: <423531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423531/commits/7e1baf828c54d7cb9140001c89fdcf77a45532ff
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/musescore.nix | 153 +++++++++++++++++++-------------------
 2 files changed, 76 insertions(+), 79 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..a6a80ca399ac 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -901,7 +901,7 @@ in
   mumble = runTest ./mumble.nix;
   # Fails on aarch64-linux at the PDF creation step - need to debug this on an
   # aarch64 machine..
-  musescore = handleTestOn [ "x86_64-linux" ] ./musescore.nix { };
+  musescore = runTestOn [ "x86_64-linux" ] ./musescore.nix;
   music-assistant = runTest ./music-assistant.nix;
   munin = runTest ./munin.nix;
   mutableUsers = runTest ./mutable-users.nix;
diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
index f34f4514dc65..832fac93e7cb 100644
--- a/nixos/tests/musescore.nix
+++ b/nixos/tests/musescore.nix
@@ -1,98 +1,95 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-
-  let
-    # Make sure we don't have to go through the startup tutorial
-    customMuseScoreConfig = pkgs.writeText "MuseScore4.ini" ''
-      [application]
-      hasCompletedFirstLaunchSetup=true
-
-      [project]
-      preferredScoreCreationMode=1
-    '';
-  in
-  {
-    name = "musescore";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ turion ];
+{ lib, hostPkgs, ... }:
+
+let
+  # Make sure we don't have to go through the startup tutorial
+  customMuseScoreConfig = hostPkgs.writeText "MuseScore4.ini" ''
+    [application]
+    hasCompletedFirstLaunchSetup=true
+
+    [project]
+    preferredScoreCreationMode=1
+  '';
+in
+{
+  name = "musescore";
+  meta = with lib.maintainers; {
+    maintainers = [ turion ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./common/x11.nix
+      ];
+
+      services.xserver.enable = true;
+      environment.systemPackages = with pkgs; [
+        musescore
+        pdfgrep
+      ];
     };
 
-    nodes.machine =
-      { ... }:
-
-      {
-        imports = [
-          ./common/x11.nix
-        ];
+  enableOCR = true;
 
-        services.xserver.enable = true;
-        environment.systemPackages = with pkgs; [
-          musescore
-          pdfgrep
-        ];
-      };
+  testScript =
+    { ... }:
+    ''
+      start_all()
+      machine.wait_for_x()
 
-    enableOCR = true;
+      # Inject custom settings
+      machine.succeed("mkdir -p /root/.config/MuseScore/")
+      machine.succeed(
+          "cp ${customMuseScoreConfig} /root/.config/MuseScore/MuseScore4.ini"
+      )
 
-    testScript =
-      { ... }:
-      ''
-        start_all()
-        machine.wait_for_x()
+      # Start MuseScore window
+      machine.execute("env XDG_RUNTIME_DIR=$PWD DISPLAY=:0.0 mscore >&2 &")
 
-        # Inject custom settings
-        machine.succeed("mkdir -p /root/.config/MuseScore/")
-        machine.succeed(
-            "cp ${customMuseScoreConfig} /root/.config/MuseScore/MuseScore4.ini"
-        )
+      # Wait until MuseScore has launched
+      machine.wait_for_window("MuseScore Studio")
 
-        # Start MuseScore window
-        machine.execute("env XDG_RUNTIME_DIR=$PWD DISPLAY=:0.0 mscore >&2 &")
+      machine.screenshot("MuseScore0")
 
-        # Wait until MuseScore has launched
-        machine.wait_for_window("MuseScore Studio")
+      # Create a new score
+      machine.send_key("ctrl-n")
 
-        machine.screenshot("MuseScore0")
+      # Wait until the creation wizard appears
+      machine.wait_for_window("New score")
 
-        # Create a new score
-        machine.send_key("ctrl-n")
+      machine.screenshot("MuseScore1")
 
-        # Wait until the creation wizard appears
-        machine.wait_for_window("New score")
+      machine.send_key("tab")
+      machine.send_key("tab")
+      machine.send_key("ret")
 
-        machine.screenshot("MuseScore1")
+      machine.sleep(2)
 
-        machine.send_key("tab")
-        machine.send_key("tab")
-        machine.send_key("ret")
+      machine.send_key("tab")
+      # Type the beginning of https://de.wikipedia.org/wiki/Alle_meine_Entchen
+      machine.send_chars("cdef6gg5aaaa7g")
+      machine.sleep(1)
 
-        machine.sleep(2)
+      machine.screenshot("MuseScore2")
 
-        machine.send_key("tab")
-        # Type the beginning of https://de.wikipedia.org/wiki/Alle_meine_Entchen
-        machine.send_chars("cdef6gg5aaaa7g")
-        machine.sleep(1)
+      # Go to the export dialogue and create a PDF
+      machine.send_key("ctrl-p")
 
-        machine.screenshot("MuseScore2")
+      # Wait until the Print dialogue appears.
+      machine.wait_for_window("Print")
 
-        # Go to the export dialogue and create a PDF
-        machine.send_key("ctrl-p")
+      machine.screenshot("MuseScore4")
+      machine.send_key("alt-p")
+      machine.sleep(1)
 
-        # Wait until the Print dialogue appears.
-        machine.wait_for_window("Print")
+      machine.screenshot("MuseScore5")
 
-        machine.screenshot("MuseScore4")
-        machine.send_key("alt-p")
-        machine.sleep(1)
+      # Wait until PDF is exported
+      machine.wait_for_file('"/root/Untitled score.pdf"')
 
-        machine.screenshot("MuseScore5")
-
-        # Wait until PDF is exported
-        machine.wait_for_file('"/root/Untitled score.pdf"')
-
-        ## Check that it contains the title of the score
-        machine.succeed('pdfgrep "Untitled score" "/root/Untitled score.pdf"')
-        machine.copy_from_vm("/root/Untitled score.pdf")
-      '';
-  }
-)
+      ## Check that it contains the title of the score
+      machine.succeed('pdfgrep "Untitled score" "/root/Untitled score.pdf"')
+      machine.copy_from_vm("/root/Untitled score.pdf")
+    '';
+}
