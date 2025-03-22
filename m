From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.morph-browser: Migrate to runTest
Date: Sat, 22 Mar 2025 14:51:22 +0000
Message-ID: <392112.patch.5d371953decf@nixpkgs.nixlore.dev>
In-Reply-To: <392112@nixpkgs.nixlore.dev>
References: <392112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392112/commits/5d371953decf919356ef36edf54ea3edaf4c67ae
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |  2 +-
 nixos/tests/morph-browser.nix | 92 +++++++++++++++++------------------
 2 files changed, 46 insertions(+), 48 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e2864ac0457c..ff53efd6f0ba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -725,7 +725,7 @@ in {
   moodle = handleTest ./moodle.nix {};
   moonraker = handleTest ./moonraker.nix {};
   mopidy = handleTest ./mopidy.nix {};
-  morph-browser = handleTest ./morph-browser.nix { };
+  morph-browser = runTest ./morph-browser.nix;
   morty = handleTest ./morty.nix {};
   mosquitto = handleTest ./mosquitto.nix {};
   moosefs = handleTest ./moosefs.nix {};
diff --git a/nixos/tests/morph-browser.nix b/nixos/tests/morph-browser.nix
index ec526e31c3c3..d75b3444be5a 100644
--- a/nixos/tests/morph-browser.nix
+++ b/nixos/tests/morph-browser.nix
@@ -1,57 +1,55 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "morph-browser-standalone";
-    meta.maintainers = lib.teams.lomiri.members;
-
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        imports = [
-          ./common/x11.nix
+{ pkgs, lib, ... }:
+{
+  name = "morph-browser-standalone";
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
+          morph-browser
         ];
-
-        services.xserver.enable = true;
-
-        environment = {
-          systemPackages = with pkgs.lomiri; [
-            suru-icon-theme
-            morph-browser
-          ];
-          variables = {
-            UITK_ICON_THEME = "suru";
-          };
+        variables = {
+          UITK_ICON_THEME = "suru";
         };
+      };
 
-        i18n.supportedLocales = [ "all" ];
+      i18n.supportedLocales = [ "all" ];
 
-        fonts.packages = with pkgs; [
-          # Intended font & helps with OCR
-          ubuntu-classic
-        ];
-      };
+      fonts.packages = with pkgs; [
+        # Intended font & helps with OCR
+        ubuntu-classic
+      ];
+    };
 
-    enableOCR = true;
+  enableOCR = true;
 
-    testScript = ''
-      machine.wait_for_x()
+  testScript = ''
+    machine.wait_for_x()
 
-      with subtest("morph browser launches"):
-          machine.execute("morph-browser >&2 &")
-          machine.wait_for_text(r"Web Browser|New|sites|Bookmarks")
-          machine.screenshot("morph_open")
+    with subtest("morph browser launches"):
+        machine.execute("morph-browser >&2 &")
+        machine.wait_for_text(r"Web Browser|New|sites|Bookmarks")
+        machine.screenshot("morph_open")
 
-      with subtest("morph browser displays HTML"):
-          machine.send_chars("file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html\n")
-          machine.wait_for_text("Valgrind Documentation")
-          machine.screenshot("morph_htmlcontent")
+    with subtest("morph browser displays HTML"):
+        machine.send_chars("file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html\n")
+        machine.wait_for_text("Valgrind Documentation")
+        machine.screenshot("morph_htmlcontent")
 
-      machine.succeed("pkill -f morph-browser")
+    machine.succeed("pkill -f morph-browser")
 
-      with subtest("morph browser localisation works"):
-          machine.execute("env LANG=de_DE.UTF-8 morph-browser >&2 &")
-          machine.wait_for_text(r"Web-Browser|Neuer|Seiten|Lesezeichen")
-          machine.screenshot("morph_localised")
-    '';
-  }
-)
+    with subtest("morph browser localisation works"):
+        machine.execute("env LANG=de_DE.UTF-8 morph-browser >&2 &")
+        machine.wait_for_text(r"Web-Browser|Neuer|Seiten|Lesezeichen")
+        machine.screenshot("morph_localised")
+  '';
+}
