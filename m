From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.ydotool.{customGroup,headless,wayland,x11}: handleTest -> runTest
Date: Wed, 09 Jul 2025 02:57:13 +0000
Message-ID: <423687.patch.1889fc8f2f33@nixpkgs.nixlore.dev>
In-Reply-To: <423687@nixpkgs.nixlore.dev>
References: <423687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423687/commits/1889fc8f2f33420db9fb5434efc06fbe3d603987
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   5 +-
 nixos/tests/ydotool.nix   | 272 ++++++++++++++++++++------------------
 2 files changed, 146 insertions(+), 131 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..1eb13f26a134 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1555,7 +1555,10 @@ in
   xterm = runTest ./xterm.nix;
   xxh = runTest ./xxh.nix;
   yarr = runTest ./yarr.nix;
-  ydotool = handleTest ./ydotool.nix { };
+  ydotool = import ./ydotool.nix {
+    inherit (pkgs) lib;
+    inherit runTest;
+  };
   yggdrasil = runTest ./yggdrasil.nix;
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
diff --git a/nixos/tests/ydotool.nix b/nixos/tests/ydotool.nix
index 7a739392aa56..72d3ffb1f536 100644
--- a/nixos/tests/ydotool.nix
+++ b/nixos/tests/ydotool.nix
@@ -1,16 +1,12 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-  lib ? pkgs.lib,
-}:
+{ runTest, lib }:
 let
-  makeTest = import ./make-test-python.nix;
   textInput = "This works.";
   inputBoxText = "Enter input";
-  inputBox = pkgs.writeShellScript "zenity-input" ''
-    ${lib.getExe pkgs.zenity} --entry --text '${inputBoxText}:' > /tmp/output &
-  '';
+  inputBox =
+    pkgs:
+    pkgs.writeShellScript "zenity-input" ''
+      ${lib.getExe pkgs.zenity} --entry --text '${inputBoxText}:' > /tmp/output &
+    '';
   asUser = ''
     def as_user(cmd: str):
         """
@@ -20,124 +16,137 @@ let
   '';
 in
 {
-  headless = makeTest {
-    name = "headless";
+  headless = runTest (
+    { lib, ... }:
+    {
+      name = "headless";
 
-    enableOCR = true;
+      enableOCR = true;
 
-    nodes.machine = {
-      imports = [ ./common/user-account.nix ];
+      nodes.machine = {
+        imports = [ ./common/user-account.nix ];
 
-      users.users.alice.extraGroups = [ "ydotool" ];
+        users.users.alice.extraGroups = [ "ydotool" ];
 
-      programs.ydotool.enable = true;
+        programs.ydotool.enable = true;
 
-      services.getty.autologinUser = "alice";
-    };
+        services.getty.autologinUser = "alice";
+      };
 
-    testScript =
-      asUser
-      + ''
-        start_all()
+      testScript =
+        asUser
+        + ''
+          start_all()
+
+          machine.wait_for_unit("multi-user.target")
+          machine.wait_for_text("alice")
+          machine.succeed(as_user("ydotool type 'echo ${textInput} > /tmp/output'")) # text input
+          machine.succeed(as_user("ydotool key 28:1 28:0")) # text input
+          machine.screenshot("headless_input")
+          machine.wait_for_file("/tmp/output")
+          machine.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input
+        '';
+
+      meta.maintainers = with lib.maintainers; [
+        OPNA2608
+        quantenzitrone
+      ];
+    }
+  );
 
-        machine.wait_for_unit("multi-user.target")
-        machine.wait_for_text("alice")
-        machine.succeed(as_user("ydotool type 'echo ${textInput} > /tmp/output'")) # text input
-        machine.succeed(as_user("ydotool key 28:1 28:0")) # text input
-        machine.screenshot("headless_input")
-        machine.wait_for_file("/tmp/output")
-        machine.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input
-      '';
+  x11 = runTest (
+    { config, lib, ... }:
+    {
+      name = "x11";
+
+      enableOCR = true;
 
-    meta.maintainers = with lib.maintainers; [
-      OPNA2608
-      quantenzitrone
-    ];
-  };
+      nodes.machine =
+        { lib, ... }:
+        {
+          imports = [
+            ./common/user-account.nix
+            ./common/auto.nix
+            ./common/x11.nix
+          ];
 
-  x11 = makeTest {
-    name = "x11";
+          users.users.alice.extraGroups = [ "ydotool" ];
 
-    enableOCR = true;
+          programs.ydotool.enable = true;
 
-    nodes.machine = {
-      imports = [
-        ./common/user-account.nix
-        ./common/auto.nix
-        ./common/x11.nix
+          test-support.displayManager.auto = {
+            enable = true;
+            user = "alice";
+          };
+
+          services.xserver.windowManager.dwm.enable = true;
+          services.displayManager.defaultSession = lib.mkForce "none+dwm";
+        };
+
+      testScript =
+        asUser
+        + ''
+          start_all()
+
+          machine.wait_for_x()
+          machine.execute(as_user("${inputBox config.node.pkgs}"))
+          machine.wait_for_text("${inputBoxText}")
+          machine.succeed(as_user("ydotool type '${textInput}'")) # text input
+          machine.screenshot("x11_input")
+          machine.succeed(as_user("ydotool mousemove -a 400 110")) # mouse input
+          machine.succeed(as_user("ydotool click 0xC0")) # mouse input
+          machine.wait_for_file("/tmp/output")
+          machine.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input
+        '';
+
+      meta.maintainers = with lib.maintainers; [
+        OPNA2608
+        quantenzitrone
       ];
+    }
+  );
 
-      users.users.alice.extraGroups = [ "ydotool" ];
+  wayland = runTest (
+    { lib, ... }:
+    {
+      name = "wayland";
 
-      programs.ydotool.enable = true;
+      enableOCR = true;
 
-      test-support.displayManager.auto = {
-        enable = true;
-        user = "alice";
-      };
+      nodes.machine =
+        { pkgs, ... }:
+        {
+          imports = [ ./common/user-account.nix ];
 
-      services.xserver.windowManager.dwm.enable = true;
-      services.displayManager.defaultSession = lib.mkForce "none+dwm";
-    };
+          services.cage = {
+            enable = true;
+            user = "alice";
+          };
+
+          programs.ydotool.enable = true;
 
-    testScript =
-      asUser
-      + ''
+          services.cage.program = inputBox pkgs;
+        };
+
+      testScript = ''
         start_all()
 
-        machine.wait_for_x()
-        machine.execute(as_user("${inputBox}"))
+        machine.wait_for_unit("graphical.target")
         machine.wait_for_text("${inputBoxText}")
-        machine.succeed(as_user("ydotool type '${textInput}'")) # text input
-        machine.screenshot("x11_input")
-        machine.succeed(as_user("ydotool mousemove -a 400 110")) # mouse input
-        machine.succeed(as_user("ydotool click 0xC0")) # mouse input
+        machine.succeed("ydotool type '${textInput}'") # text input
+        machine.screenshot("wayland_input")
+        machine.succeed("ydotool mousemove -a 100 100") # mouse input
+        machine.succeed("ydotool click 0xC0") # mouse input
         machine.wait_for_file("/tmp/output")
         machine.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input
       '';
 
-    meta.maintainers = with lib.maintainers; [
-      OPNA2608
-      quantenzitrone
-    ];
-  };
-
-  wayland = makeTest {
-    name = "wayland";
-
-    enableOCR = true;
-
-    nodes.machine = {
-      imports = [ ./common/user-account.nix ];
-
-      services.cage = {
-        enable = true;
-        user = "alice";
-      };
-
-      programs.ydotool.enable = true;
-
-      services.cage.program = inputBox;
-    };
-
-    testScript = ''
-      start_all()
-
-      machine.wait_for_unit("graphical.target")
-      machine.wait_for_text("${inputBoxText}")
-      machine.succeed("ydotool type '${textInput}'") # text input
-      machine.screenshot("wayland_input")
-      machine.succeed("ydotool mousemove -a 100 100") # mouse input
-      machine.succeed("ydotool click 0xC0") # mouse input
-      machine.wait_for_file("/tmp/output")
-      machine.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input
-    '';
-
-    meta.maintainers = with lib.maintainers; [
-      OPNA2608
-      quantenzitrone
-    ];
-  };
+      meta.maintainers = with lib.maintainers; [
+        OPNA2608
+        quantenzitrone
+      ];
+    }
+  );
 
   customGroup =
     let
@@ -147,38 +156,41 @@ in
       outsideGroupUsername = "other-user";
       groupName = "custom-group";
     in
-    makeTest {
-      inherit name;
-
-      nodes."${nodeName}" = {
-        programs.ydotool = {
-          enable = true;
-          group = groupName;
-        };
+    runTest (
+      { lib, ... }:
+      {
+        inherit name;
+
+        nodes."${nodeName}" = {
+          programs.ydotool = {
+            enable = true;
+            group = groupName;
+          };
 
-        users.users = {
-          "${insideGroupUsername}" = {
-            isNormalUser = true;
-            extraGroups = [ groupName ];
+          users.users = {
+            "${insideGroupUsername}" = {
+              isNormalUser = true;
+              extraGroups = [ groupName ];
+            };
+            "${outsideGroupUsername}".isNormalUser = true;
           };
-          "${outsideGroupUsername}".isNormalUser = true;
         };
-      };
 
-      testScript = ''
-        start_all()
+        testScript = ''
+          start_all()
 
-        # Wait for service to start
-        ${nodeName}.wait_for_unit("multi-user.target")
-        ${nodeName}.wait_for_unit("ydotoold.service")
+          # Wait for service to start
+          ${nodeName}.wait_for_unit("multi-user.target")
+          ${nodeName}.wait_for_unit("ydotoold.service")
 
-        # Verify that user with the configured group can use the service
-        ${nodeName}.succeed("sudo --login --user=${insideGroupUsername} ydotool type 'Hello, World!'")
+          # Verify that user with the configured group can use the service
+          ${nodeName}.succeed("sudo --login --user=${insideGroupUsername} ydotool type 'Hello, World!'")
 
-        # Verify that user without the configured group can't use the service
-        ${nodeName}.fail("sudo --login --user=${outsideGroupUsername} ydotool type 'Hello, World!'")
-      '';
+          # Verify that user without the configured group can't use the service
+          ${nodeName}.fail("sudo --login --user=${outsideGroupUsername} ydotool type 'Hello, World!'")
+        '';
 
-      meta.maintainers = with lib.maintainers; [ l0b0 ];
-    };
+        meta.maintainers = with lib.maintainers; [ l0b0 ];
+      }
+    );
 }
