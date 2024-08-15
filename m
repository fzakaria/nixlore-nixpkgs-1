From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] tests/ayatana-indicators: nixfmt, modernise
Date: Thu, 15 Aug 2024 20:40:05 +0000
Message-ID: <334952.patch.cc01673c2306@nixpkgs.nixlore.dev>
In-Reply-To: <334952@nixpkgs.nixlore.dev>
References: <334952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334952/commits/cc01673c2306b109f775b455d04dd1c91217748c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |   2 +-
 nixos/tests/ayatana-indicators.nix | 229 ++++++++++++++++-------------
 2 files changed, 124 insertions(+), 107 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e00c6b2b39d3..3f65687d5a31 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -141,7 +141,7 @@ in {
   authelia = handleTest ./authelia.nix {};
   avahi = handleTest ./avahi.nix {};
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
-  ayatana-indicators = handleTest ./ayatana-indicators.nix {};
+  ayatana-indicators = runTest ./ayatana-indicators.nix;
   babeld = handleTest ./babeld.nix {};
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bcachefs.nix {};
diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
index cfd4d8099d11..d2f904396182 100644
--- a/nixos/tests/ayatana-indicators.nix
+++ b/nixos/tests/ayatana-indicators.nix
@@ -1,116 +1,133 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: let
+{ pkgs, lib, ... }:
+let
   user = "alice";
-in {
+in
+{
   name = "ayatana-indicators";
 
   meta = {
     maintainers = lib.teams.lomiri.members;
   };
 
-  nodes.machine = { config, ... }: {
-    imports = [
-      ./common/auto.nix
-      ./common/user-account.nix
-    ];
-
-    test-support.displayManager.auto = {
-      enable = true;
-      inherit user;
-    };
-
-    services.xserver = {
-      enable = true;
-      desktopManager.mate.enable = true;
-    };
-    services.displayManager.defaultSession = lib.mkForce "mate";
-
-    services.ayatana-indicators = {
-      enable = true;
-      packages = with pkgs; [
-        ayatana-indicator-datetime
-        ayatana-indicator-display
-        ayatana-indicator-messages
-        ayatana-indicator-power
-        ayatana-indicator-session
-        ayatana-indicator-sound
-      ] ++ (with pkgs.lomiri; [
-        lomiri-indicator-network
-        telephony-service
-      ]);
-    };
-
-    # Setup needed by some indicators
-
-    services.accounts-daemon.enable = true; # messages
-
-    hardware.pulseaudio.enable = true; # sound
-
-    # Lomiri-ish setup for Lomiri indicators
-    # TODO move into a Lomiri module, once the package set is far enough for the DE to start
-
-    networking.networkmanager.enable = true; # lomiri-network-indicator
-    # TODO potentially urfkill for lomiri-network-indicator?
-
-    services.dbus.packages = with pkgs.lomiri; [
-      libusermetrics
-    ];
-
-    environment.systemPackages = with pkgs.lomiri; [
-      lomiri-schemas
-    ];
-
-    services.telepathy.enable = true;
-
-    users.users.usermetrics = {
-      group = "usermetrics";
-      home = "/var/lib/usermetrics";
-      createHome = true;
-      isSystemUser = true;
+  nodes.machine =
+    { config, ... }:
+    {
+      imports = [
+        ./common/auto.nix
+        ./common/user-account.nix
+      ];
+
+      test-support.displayManager.auto = {
+        enable = true;
+        inherit user;
+      };
+
+      services.xserver = {
+        enable = true;
+        desktopManager.mate.enable = true;
+      };
+      services.displayManager.defaultSession = lib.mkForce "mate";
+
+      services.ayatana-indicators = {
+        enable = true;
+        packages =
+          with pkgs;
+          [
+            ayatana-indicator-datetime
+            ayatana-indicator-display
+            ayatana-indicator-messages
+            ayatana-indicator-power
+            ayatana-indicator-session
+            ayatana-indicator-sound
+          ]
+          ++ (with pkgs.lomiri; [
+            lomiri-indicator-network
+            telephony-service
+          ]);
+      };
+
+      # Setup needed by some indicators
+
+      services.accounts-daemon.enable = true; # messages
+
+      hardware.pulseaudio.enable = true; # sound
+
+      # Lomiri-ish setup for Lomiri indicators
+      # TODO move into a Lomiri module, once the package set is far enough for the DE to start
+
+      networking.networkmanager.enable = true; # lomiri-network-indicator
+      # TODO potentially urfkill for lomiri-network-indicator?
+
+      services.dbus.packages = with pkgs.lomiri; [ libusermetrics ];
+
+      environment.systemPackages = with pkgs.lomiri; [ lomiri-schemas ];
+
+      services.telepathy.enable = true;
+
+      users.users.usermetrics = {
+        group = "usermetrics";
+        home = "/var/lib/usermetrics";
+        createHome = true;
+        isSystemUser = true;
+      };
+
+      users.groups.usermetrics = { };
     };
 
-    users.groups.usermetrics = { };
-  };
-
   # TODO session indicator starts up in a semi-broken state, but works fine after a restart. maybe being started before graphical session is truly up & ready?
-  testScript = { nodes, ... }: let
-    runCommandOverServiceList = list: command:
-      lib.strings.concatMapStringsSep "\n" command list;
-
-    runCommandOverAyatanaIndicators = runCommandOverServiceList
-      (builtins.filter
-        (service: !(lib.strings.hasPrefix "lomiri" service || lib.strings.hasPrefix "telephony-service" service))
-        nodes.machine.systemd.user.targets."ayatana-indicators".wants);
-
-    runCommandOverAllIndicators = runCommandOverServiceList
-      nodes.machine.systemd.user.targets."ayatana-indicators".wants;
-  in ''
-    start_all()
-    machine.wait_for_x()
-
-    # Desktop environment should reach graphical-session.target
-    machine.wait_for_unit("graphical-session.target", "${user}")
-
-    # MATE relies on XDG autostart to bring up the indicators.
-    # Not sure *when* XDG autostart fires them up, and awaiting pgrep success seems to misbehave?
-    machine.sleep(10)
-
-    # Now check if all indicators were brought up successfully, and kill them for later
-  '' + (runCommandOverAyatanaIndicators (service: let serviceExec = builtins.replaceStrings [ "." ] [ "-" ] service; in ''
-    machine.wait_until_succeeds("pgrep -u ${user} -f ${serviceExec}")
-    machine.succeed("pkill -f ${serviceExec}")
-  '')) + ''
-
-    # Ayatana target is the preferred way of starting up indicators on SystemD session, the graphical session is responsible for starting this if it supports them.
-    # Mate currently doesn't do this, so start it manually for checking (https://github.com/mate-desktop/mate-indicator-applet/issues/63)
-    machine.systemctl("start ayatana-indicators.target", "${user}")
-    machine.wait_for_unit("ayatana-indicators.target", "${user}")
-
-    # Let all indicator services do their startups, potential post-launch crash & restart cycles so we can properly check for failures
-    # Not sure if there's a better way of awaiting this without false-positive potential
-    machine.sleep(10)
-
-    # Now check if all indicator services were brought up successfully
-  '' + runCommandOverAllIndicators (service: ''
-    machine.wait_for_unit("${service}", "${user}")
-  '');
-})
+  testScript =
+    { nodes, ... }:
+    let
+      runCommandOverServiceList = list: command: lib.strings.concatMapStringsSep "\n" command list;
+
+      runCommandOverAyatanaIndicators = runCommandOverServiceList (
+        builtins.filter (
+          service:
+          !(lib.strings.hasPrefix "lomiri" service || lib.strings.hasPrefix "telephony-service" service)
+        ) nodes.machine.systemd.user.targets."ayatana-indicators".wants
+      );
+
+      runCommandOverAllIndicators =
+        runCommandOverServiceList
+          nodes.machine.systemd.user.targets."ayatana-indicators".wants;
+    in
+    ''
+      start_all()
+      machine.wait_for_x()
+
+      # Desktop environment should reach graphical-session.target
+      machine.wait_for_unit("graphical-session.target", "${user}")
+
+      # MATE relies on XDG autostart to bring up the indicators.
+      # Not sure *when* XDG autostart fires them up, and awaiting pgrep success seems to misbehave?
+      machine.sleep(10)
+
+      # Now check if all indicators were brought up successfully, and kill them for later
+    ''
+    + (runCommandOverAyatanaIndicators (
+      service:
+      let
+        serviceExec = builtins.replaceStrings [ "." ] [ "-" ] service;
+      in
+      ''
+        machine.wait_until_succeeds("pgrep -u ${user} -f ${serviceExec}")
+        machine.succeed("pkill -f ${serviceExec}")
+      ''
+    ))
+    + ''
+
+      # Ayatana target is the preferred way of starting up indicators on SystemD session, the graphical session is responsible for starting this if it supports them.
+      # Mate currently doesn't do this, so start it manually for checking (https://github.com/mate-desktop/mate-indicator-applet/issues/63)
+      machine.systemctl("start ayatana-indicators.target", "${user}")
+      machine.wait_for_unit("ayatana-indicators.target", "${user}")
+
+      # Let all indicator services do their startups, potential post-launch crash & restart cycles so we can properly check for failures
+      # Not sure if there's a better way of awaiting this without false-positive potential
+      machine.sleep(10)
+
+      # Now check if all indicator services were brought up successfully
+    ''
+    + runCommandOverAllIndicators (service: ''
+      machine.wait_for_unit("${service}", "${user}")
+    '');
+}
