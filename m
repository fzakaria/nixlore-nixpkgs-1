From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixosTests.lomiri-calendar-app: init
Date: Fri, 20 Dec 2024 22:52:08 +0000
Message-ID: <366949.patch.883665e98775@nixpkgs.nixlore.dev>
In-Reply-To: <366949@nixpkgs.nixlore.dev>
References: <366949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366949/commits/883665e9877538f557023b8e9c6cb511cf15ce60
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/lomiri-calendar-app.nix           | 79 +++++++++++++++++++
 .../lomiri-calendar-app/default.nix           |  2 +
 3 files changed, 82 insertions(+)
 create mode 100644 nixos/tests/lomiri-calendar-app.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 24d6e0725f2a..41b63ad36024 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -564,6 +564,7 @@ in {
   #logstash = handleTest ./logstash.nix {};
   lomiri = discoverTests (import ./lomiri.nix);
   lomiri-calculator-app = runTest ./lomiri-calculator-app.nix;
+  lomiri-calendar-app = runTest ./lomiri-calendar-app.nix;
   lomiri-camera-app = runTest ./lomiri-camera-app.nix;
   lomiri-clock-app = runTest ./lomiri-clock-app.nix;
   lomiri-docviewer-app = runTest ./lomiri-docviewer-app.nix;
diff --git a/nixos/tests/lomiri-calendar-app.nix b/nixos/tests/lomiri-calendar-app.nix
new file mode 100644
index 000000000000..5530e9e36075
--- /dev/null
+++ b/nixos/tests/lomiri-calendar-app.nix
@@ -0,0 +1,79 @@
+{ pkgs, lib, ... }:
+{
+  name = "lomiri-calendar-app-standalone";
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
+          ++ (with pkgs.lomiri; [
+            suru-icon-theme
+            lomiri-calendar-app
+          ]);
+        variables = {
+          UITK_ICON_THEME = "suru";
+        };
+      };
+
+      i18n.supportedLocales = [ "all" ];
+
+      fonts.packages = with pkgs; [
+        # Intended font & helps with OCR
+        ubuntu-classic
+      ];
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("lomiri calendar launches"):
+        machine.succeed("lomiri-calendar-app >&2 &")
+        machine.wait_for_text(r"(January|February|March|April|May|June|July|August|September|October|November|December)")
+        machine.screenshot("lomiri-calendar")
+
+    with subtest("lomiri calendar works"):
+        # Switch to Agenda tab, less busy
+        machine.succeed("xdotool mousemove 300 50 click 1")
+
+        # Still on main page
+        machine.succeed("xdotool mousemove 500 650 click 1")
+        machine.wait_for_text(r"(Date|Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday|All day|Name|Details|More)")
+        machine.screenshot("lomiri-calendar_newevent")
+
+        # On New Event page
+        machine.succeed("xdotool mousemove 500 230 click 1")
+        machine.send_chars("foobar")
+        machine.sleep(2) # make sure they're actually in there
+        machine.succeed("xdotool mousemove 780 40 click 1")
+        machine.wait_for_text("Agenda")
+        machine.screenshot("lomiri-calendar_eventadded")
+
+        # Back on main page
+        # Event was created, does it have the correct name?
+        machine.wait_for_text("foobar")
+        machine.screenshot("lomiri-calendar_works")
+
+    machine.succeed("pkill -f lomiri-calendar-app")
+
+    with subtest("lomiri calendar localisation works"):
+        machine.succeed("env LANG=de_DE.UTF-8 lomiri-calendar-app >&2 &")
+        machine.wait_for_text(r"(Montag|Dienstag|Mittwoch|Donnerstag|Freitag|Samstag|Sonntag)")
+        machine.screenshot("lomiri-calendar_localised")
+  '';
+}
diff --git a/pkgs/desktops/lomiri/applications/lomiri-calendar-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-calendar-app/default.nix
index 80dc99584595..8058a4372207 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-calendar-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-calendar-app/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   fetchpatch,
   gitUpdater,
+  nixosTests,
   accounts-qml-module,
   buteo-syncfw,
   cmake,
@@ -141,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
+    tests.vm = nixosTests.lomiri-calendar-app;
     updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
