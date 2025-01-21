From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] {nixos,nixosTests}/earlyoom: enable DynamicUser for dbus-broker
Date: Tue, 21 Jan 2025 22:06:01 +0000
Message-ID: <375649.patch.f1e8fef25404@nixpkgs.nixlore.dev>
In-Reply-To: <375649@nixpkgs.nixlore.dev>
References: <375649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375649/commits/f1e8fef25404d72b373fcf8a7b119a779c4b6cee
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The D-Bus issue only exists for default dbus implementation, so only
apply the workaround in that case.
---
 nixos/modules/services/system/earlyoom.nix |  7 +-
 nixos/tests/all-tests.nix                  | 11 ++-
 nixos/tests/earlyoom-notify.nix            | 86 ----------------------
 nixos/tests/earlyoom.nix                   | 42 -----------
 nixos/tests/earlyoom/basic.nix             | 42 +++++++++++
 nixos/tests/earlyoom/notify.nix            | 86 ++++++++++++++++++++++
 6 files changed, 142 insertions(+), 132 deletions(-)
 delete mode 100644 nixos/tests/earlyoom-notify.nix
 delete mode 100644 nixos/tests/earlyoom.nix
 create mode 100644 nixos/tests/earlyoom/basic.nix
 create mode 100644 nixos/tests/earlyoom/notify.nix

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 9fd490486a3c..47974d346629 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -178,10 +178,13 @@ in
       # from /etc/default/earlyoom.
       serviceConfig.EnvironmentFile = "";
 
-      # Workaround: Upstream DynamicUser=true prevents notifications being sent to D-Bus.
+      # Workaround: DynamicUser=true breaks D-Bus sending. This issue only
+      # exists on default dbus implementation, not on dbus-broker.
       # - earlyoom: https://github.com/NixOS/nixpkgs/issues/374959
       # - systemd: https://github.com/systemd/systemd/issues/22737
-      serviceConfig.DynamicUser = mkDefault (!cfg.enableNotifications);
+      serviceConfig.DynamicUser = mkDefault (
+        !cfg.enableNotifications || config.services.dbus.implementation != "dbus"
+      );
 
       environment.EARLYOOM_ARGS =
         lib.cli.toGNUCommandLineShell { } {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dbd6a9394828..c30599171504 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -291,8 +291,15 @@ in {
   druid = handleTestOn [ "x86_64-linux" ] ./druid {};
   drbd-driver = handleTest ./drbd-driver.nix {};
   dublin-traceroute = handleTest ./dublin-traceroute.nix {};
-  earlyoom = runTestOn ["x86_64-linux"] ./earlyoom.nix;
-  earlyoom-notify = runTestOn ["x86_64-linux"] ./earlyoom-notify.nix;
+  earlyoom.basic = runTestOn ["x86_64-linux"] ./earlyoom/basic.nix;
+  earlyoom.notify-dbus = runTestOn ["x86_64-linux"] {
+    imports = [ ./earlyoom/notify.nix ];
+    defaults.services.dbus.implementation = "dbus";
+  };
+  earlyoom.notify-broker = runTestOn ["x86_64-linux"] {
+    imports = [ ./earlyoom/notify.nix ];
+    defaults.services.dbus.implementation = "broker";
+  };
   early-mount-options = handleTest ./early-mount-options.nix {};
   ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-config or {};
   ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-nixops or {};
diff --git a/nixos/tests/earlyoom-notify.nix b/nixos/tests/earlyoom-notify.nix
deleted file mode 100644
index c333db8bee09..000000000000
--- a/nixos/tests/earlyoom-notify.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{ lib, ... }:
-{
-  name = "earlyoom-notify";
-  meta = {
-    maintainers = with lib.maintainers; [
-      oxalica
-    ];
-  };
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      # Automatically login on tty1 as a normal user:
-      imports = [ ./common/user-account.nix ];
-      services.getty.autologinUser = "alice";
-
-      # Limit VM resource usage.
-      virtualisation.memorySize = 1024;
-
-      services.earlyoom = {
-        enable = true;
-        # Use SIGKILL, or `tail` will catch SIGTERM and exit successfully.
-        freeMemKillThreshold = 90;
-        enableNotifications = true;
-      };
-
-      systemd.services.testbloat = {
-        description = "Create a lot of memory pressure";
-        serviceConfig = {
-          OOMScoreAdjust = 1000;
-          ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
-        };
-      };
-
-      environment.systemPackages = [ pkgs.mako ];
-
-      programs.sway.enable = true;
-      # Automatically configure and start Sway when logging in on tty1:
-      programs.bash.loginShellInit = ''
-        if [ "$(tty)" = "/dev/tty1" ]; then
-          set -e
-          install -D /etc/sway/config ~/.config/sway/config
-          sway --validate && sway
-        fi
-      '';
-
-      environment.variables."WLR_RENDERER" = "pixman";
-    };
-
-  testScript =
-    { nodes, ... }:
-    let
-      sudo = "sudo -u alice XDG_RUNTIME_DIR=/run/user/${toString nodes.machine.users.users.alice.uid} --";
-    in
-    ''
-      import json
-
-      machine.wait_for_unit("earlyoom.service")
-      # NB. Don't use `wait_for_unit` because it will fail with no pending jobs
-      # before sway starting the systemdtarget.
-      machine.wait_until_succeeds("${sudo} systemctl --user is-active graphical-session.target")
-
-      with subtest("should have plenty free memory before the test"):
-        memoryStatStr = machine.succeed("cat /proc/meminfo")
-        print(memoryStatStr)
-        memoryStat = dict(line.split()[:2] for line in memoryStatStr.splitlines())
-        assert float(memoryStat["MemFree:"]) / float(memoryStat["MemTotal:"]) > 0.5
-
-      with subtest("earlyoom should kill the bad service"):
-          machine.fail("systemctl start --wait testbloat.service")
-          assert machine.get_unit_info("testbloat.service")["Result"] == "signal"
-          output = machine.succeed('journalctl -u earlyoom.service -b0')
-          assert 'low memory! at or below SIGKILL limits' in output
-
-      with subtest("mako should get a notification"):
-        def hasOOMNotification(_last_try):
-          ret = json.loads(machine.succeed("${sudo} makoctl list"))
-          return any(
-            "Low memory! Killing process" in n["body"]["data"] \
-            for ns in ret["data"] \
-            for n in ns);
-        retry(hasOOMNotification)
-
-      machine.screenshot("got-oom-notification")
-    '';
-}
diff --git a/nixos/tests/earlyoom.nix b/nixos/tests/earlyoom.nix
deleted file mode 100644
index ef5f75db46e4..000000000000
--- a/nixos/tests/earlyoom.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, ... }:
-{
-  name = "earlyoom";
-  meta = {
-    maintainers = with lib.maintainers; [
-      ncfavier
-      AndersonTorres
-      oxalica
-    ];
-  };
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      # Limit VM resource usage.
-      virtualisation.memorySize = 1024;
-
-      services.earlyoom = {
-        enable = true;
-        # Use SIGKILL, or `tail` will catch SIGTERM and exit successfully.
-        freeMemKillThreshold = 90;
-      };
-
-      systemd.services.testbloat = {
-        description = "Create a lot of memory pressure";
-        serviceConfig = {
-          OOMScoreAdjust = 1000;
-          ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
-        };
-      };
-    };
-
-  testScript = ''
-    machine.wait_for_unit("earlyoom.service")
-
-    with subtest("earlyoom should kill the bad service"):
-        machine.fail("systemctl start --wait testbloat.service")
-        assert machine.get_unit_info("testbloat.service")["Result"] == "signal"
-        output = machine.succeed('journalctl -u earlyoom.service -b0')
-        assert 'low memory! at or below SIGKILL limits' in output
-  '';
-}
diff --git a/nixos/tests/earlyoom/basic.nix b/nixos/tests/earlyoom/basic.nix
new file mode 100644
index 000000000000..ef5f75db46e4
--- /dev/null
+++ b/nixos/tests/earlyoom/basic.nix
@@ -0,0 +1,42 @@
+{ lib, ... }:
+{
+  name = "earlyoom";
+  meta = {
+    maintainers = with lib.maintainers; [
+      ncfavier
+      AndersonTorres
+      oxalica
+    ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # Limit VM resource usage.
+      virtualisation.memorySize = 1024;
+
+      services.earlyoom = {
+        enable = true;
+        # Use SIGKILL, or `tail` will catch SIGTERM and exit successfully.
+        freeMemKillThreshold = 90;
+      };
+
+      systemd.services.testbloat = {
+        description = "Create a lot of memory pressure";
+        serviceConfig = {
+          OOMScoreAdjust = 1000;
+          ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("earlyoom.service")
+
+    with subtest("earlyoom should kill the bad service"):
+        machine.fail("systemctl start --wait testbloat.service")
+        assert machine.get_unit_info("testbloat.service")["Result"] == "signal"
+        output = machine.succeed('journalctl -u earlyoom.service -b0')
+        assert 'low memory! at or below SIGKILL limits' in output
+  '';
+}
diff --git a/nixos/tests/earlyoom/notify.nix b/nixos/tests/earlyoom/notify.nix
new file mode 100644
index 000000000000..ee100440f8a2
--- /dev/null
+++ b/nixos/tests/earlyoom/notify.nix
@@ -0,0 +1,86 @@
+{ lib, ... }:
+{
+  name = "earlyoom-notify";
+  meta = {
+    maintainers = with lib.maintainers; [
+      oxalica
+    ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # Automatically login on tty1 as a normal user:
+      imports = [ ../common/user-account.nix ];
+      services.getty.autologinUser = "alice";
+
+      # Limit VM resource usage.
+      virtualisation.memorySize = 1024;
+
+      services.earlyoom = {
+        enable = true;
+        # Use SIGKILL, or `tail` will catch SIGTERM and exit successfully.
+        freeMemKillThreshold = 90;
+        enableNotifications = true;
+      };
+
+      systemd.services.testbloat = {
+        description = "Create a lot of memory pressure";
+        serviceConfig = {
+          OOMScoreAdjust = 1000;
+          ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
+        };
+      };
+
+      environment.systemPackages = [ pkgs.mako ];
+
+      programs.sway.enable = true;
+      # Automatically configure and start Sway when logging in on tty1:
+      programs.bash.loginShellInit = ''
+        if [ "$(tty)" = "/dev/tty1" ]; then
+          set -e
+          install -D /etc/sway/config ~/.config/sway/config
+          sway --validate && sway
+        fi
+      '';
+
+      environment.variables."WLR_RENDERER" = "pixman";
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      sudo = "sudo -u alice XDG_RUNTIME_DIR=/run/user/${toString nodes.machine.users.users.alice.uid} --";
+    in
+    ''
+      import json
+
+      machine.wait_for_unit("earlyoom.service")
+      # NB. Don't use `wait_for_unit` because it will fail with no pending jobs
+      # before sway starting the systemdtarget.
+      machine.wait_until_succeeds("${sudo} systemctl --user is-active graphical-session.target")
+
+      with subtest("should have plenty free memory before the test"):
+        memoryStatStr = machine.succeed("cat /proc/meminfo")
+        print(memoryStatStr)
+        memoryStat = dict(line.split()[:2] for line in memoryStatStr.splitlines())
+        assert float(memoryStat["MemFree:"]) / float(memoryStat["MemTotal:"]) > 0.5
+
+      with subtest("earlyoom should kill the bad service"):
+          machine.fail("systemctl start --wait testbloat.service")
+          assert machine.get_unit_info("testbloat.service")["Result"] == "signal"
+          output = machine.succeed('journalctl -u earlyoom.service -b0')
+          assert 'low memory! at or below SIGKILL limits' in output
+
+      with subtest("mako should get a notification"):
+        def hasOOMNotification(_last_try):
+          ret = json.loads(machine.succeed("${sudo} makoctl list"))
+          return any(
+            "Low memory! Killing process" in n["body"]["data"] \
+            for ns in ret["data"] \
+            for n in ns);
+        retry(hasOOMNotification)
+
+      machine.screenshot("got-oom-notification")
+    '';
+}
