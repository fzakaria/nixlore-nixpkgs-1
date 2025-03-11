From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.{qtile,ragnarwm}: migrate to runTestOn
Date: Tue, 11 Mar 2025 20:27:21 +0000
Message-ID: <389073.patch.1434add94c3a@nixpkgs.nixlore.dev>
In-Reply-To: <389073@nixpkgs.nixlore.dev>
References: <389073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389073/commits/1434add94c3ab74a63db4165ec361a9d5cd89188
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |   4 +-
 nixos/tests/qtile/default.nix | 100 +++++++++++++++++-----------------
 nixos/tests/ragnarwm.nix      |  68 +++++++++++------------
 3 files changed, 84 insertions(+), 88 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bec1dc19d8e6..4b0a32608a02 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -959,7 +959,7 @@ in {
   qgis = handleTest ./qgis.nix { package = pkgs.qgis; };
   qgis-ltr = handleTest ./qgis.nix { package = pkgs.qgis-ltr; };
   qownnotes = handleTest ./qownnotes.nix {};
-  qtile = handleTestOn ["x86_64-linux" "aarch64-linux"] ./qtile/default.nix {};
+  qtile = runTestOn ["x86_64-linux" "aarch64-linux"] ./qtile/default.nix;
   quake3 = handleTest ./quake3.nix {};
   quicktun = handleTest ./quicktun.nix {};
   quickwit = handleTest ./quickwit.nix {};
@@ -968,7 +968,7 @@ in {
   radarr = handleTest ./radarr.nix {};
   radicale = handleTest ./radicale.nix {};
   radicle = runTest ./radicle.nix;
-  ragnarwm = handleTest ./ragnarwm.nix {};
+  ragnarwm = runTestOn ["x86_64-linux" "aarch64-linux"] ./ragnarwm.nix;
   rasdaemon = handleTest ./rasdaemon.nix {};
   rathole = handleTest ./rathole.nix {};
   readarr = handleTest ./readarr.nix {};
diff --git a/nixos/tests/qtile/default.nix b/nixos/tests/qtile/default.nix
index 547a53dcf123..edd2cb3409da 100644
--- a/nixos/tests/qtile/default.nix
+++ b/nixos/tests/qtile/default.nix
@@ -1,54 +1,52 @@
-import ../make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "qtile";
+{ lib, ... }:
+{
+  name = "qtile";
+
+  meta = {
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    let
+      # We create a custom Qtile configuration file that adds a widget from
+      # qtile-extras to the bar. This ensure that the qtile-extras package
+      # also works, and that extraPackages behave as expected.
+
+      config-deriv = pkgs.callPackage ./config.nix { };
+    in
+    {
+      imports = [
+        ../common/x11.nix
+        ../common/user-account.nix
+      ];
+      test-support.displayManager.auto.user = "alice";
+
+      services.xserver.windowManager.qtile = {
+        enable = true;
+        configFile = "${config-deriv}/config.py";
+        extraPackages = ps: [ ps.qtile-extras ];
+      };
 
-    meta = {
-      maintainers = with lib.maintainers; [ sigmanificient ];
-    };
+      services.displayManager.defaultSession = lib.mkForce "qtile";
 
-    nodes.machine =
-      { pkgs, lib, ... }:
-      let
-        # We create a custom Qtile configuration file that adds a widget from
-        # qtile-extras to the bar. This ensure that the qtile-extras package
-        # also works, and that extraPackages behave as expected.
-
-        config-deriv = pkgs.callPackage ./config.nix { };
-      in
-      {
-        imports = [
-          ../common/x11.nix
-          ../common/user-account.nix
-        ];
-        test-support.displayManager.auto.user = "alice";
-
-        services.xserver.windowManager.qtile = {
-          enable = true;
-          configFile = "${config-deriv}/config.py";
-          extraPackages = ps: [ ps.qtile-extras ];
-        };
-
-        services.displayManager.defaultSession = lib.mkForce "qtile";
-
-        environment.systemPackages = [ pkgs.kitty ];
-      };
+      environment.systemPackages = [ pkgs.kitty ];
+    };
 
-    testScript = ''
-      with subtest("ensure x starts"):
-          machine.wait_for_x()
-          machine.wait_for_file("/home/alice/.Xauthority")
-          machine.succeed("xauth merge ~alice/.Xauthority")
-
-      with subtest("ensure client is available"):
-          machine.succeed("qtile --version")
-
-      with subtest("ensure we can open a new terminal"):
-          machine.sleep(2)
-          machine.send_key("meta_l-ret")
-          machine.wait_for_window(r"alice.*?machine")
-          machine.sleep(2)
-          machine.screenshot("terminal")
-    '';
-  }
-)
+  testScript = ''
+    with subtest("ensure x starts"):
+        machine.wait_for_x()
+        machine.wait_for_file("/home/alice/.Xauthority")
+        machine.succeed("xauth merge ~alice/.Xauthority")
+
+    with subtest("ensure client is available"):
+        machine.succeed("qtile --version")
+
+    with subtest("ensure we can open a new terminal"):
+        machine.sleep(2)
+        machine.send_key("meta_l-ret")
+        machine.wait_for_window(r"alice.*?machine")
+        machine.sleep(2)
+        machine.screenshot("terminal")
+  '';
+}
diff --git a/nixos/tests/ragnarwm.nix b/nixos/tests/ragnarwm.nix
index d944fac4b910..f951f4aff389 100644
--- a/nixos/tests/ragnarwm.nix
+++ b/nixos/tests/ragnarwm.nix
@@ -1,40 +1,38 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "ragnarwm";
+{ lib, ... }:
+{
+  name = "ragnarwm";
 
-    meta = {
-      maintainers = with lib.maintainers; [ sigmanificient ];
-    };
+  meta = {
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
 
-    nodes.machine =
-      { pkgs, lib, ... }:
-      {
-        imports = [
-          ./common/x11.nix
-          ./common/user-account.nix
-        ];
-        test-support.displayManager.auto.user = "alice";
-        services.displayManager.defaultSession = lib.mkForce "ragnar";
-        services.xserver.windowManager.ragnarwm.enable = true;
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      imports = [
+        ./common/x11.nix
+        ./common/user-account.nix
+      ];
+      test-support.displayManager.auto.user = "alice";
+      services.displayManager.defaultSession = lib.mkForce "ragnar";
+      services.xserver.windowManager.ragnarwm.enable = true;
 
-        # Setup the default terminal of Ragnar
-        environment.systemPackages = [ pkgs.alacritty ];
-      };
+      # Setup the default terminal of Ragnar
+      environment.systemPackages = [ pkgs.alacritty ];
+    };
 
-    testScript = ''
-      with subtest("ensure x starts"):
-          machine.wait_for_x()
-          machine.wait_for_file("/home/alice/.Xauthority")
-          machine.succeed("xauth merge ~alice/.Xauthority")
+  testScript = ''
+    with subtest("ensure x starts"):
+        machine.wait_for_x()
+        machine.wait_for_file("/home/alice/.Xauthority")
+        machine.succeed("xauth merge ~alice/.Xauthority")
 
-      with subtest("ensure we can open a new terminal"):
-          # Sleeping a bit before the test, as it may help for sending keys
-          machine.sleep(2)
-          machine.send_key("meta_l-ret")
-          machine.wait_for_window(r"alice.*?machine")
-          machine.sleep(2)
-          machine.screenshot("terminal")
-    '';
-  }
-)
+    with subtest("ensure we can open a new terminal"):
+        # Sleeping a bit before the test, as it may help for sending keys
+        machine.sleep(2)
+        machine.send_key("meta_l-ret")
+        machine.wait_for_window(r"alice.*?machine")
+        machine.sleep(2)
+        machine.screenshot("terminal")
+  '';
+}
