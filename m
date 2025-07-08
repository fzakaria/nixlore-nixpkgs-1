From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nagios: handleTest -> runTest
Date: Tue, 08 Jul 2025 16:45:41 +0000
Message-ID: <423534.patch.f253690f029e@nixpkgs.nixlore.dev>
In-Reply-To: <423534@nixpkgs.nixlore.dev>
References: <423534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423534/commits/f253690f029eebf6bcb538f329c38834d3023a70
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/nagios.nix    | 218 +++++++++++++++++++-------------------
 2 files changed, 108 insertions(+), 112 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..8c0aca3c30c5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -912,7 +912,7 @@ in
   mysql-backup = handleTest ./mysql/mysql-backup.nix { };
   mysql-replication = handleTest ./mysql/mysql-replication.nix { };
   n8n = runTest ./n8n.nix;
-  nagios = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./nagios.nix { };
+  nagios = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./nagios.nix;
   nar-serve = runTest ./nar-serve.nix;
   nat.firewall = handleTest ./nat.nix { withFirewall = true; };
   nat.standalone = handleTest ./nat.nix { withFirewall = false; };
diff --git a/nixos/tests/nagios.nix b/nixos/tests/nagios.nix
index 9dd58215be1f..8def92b441e1 100644
--- a/nixos/tests/nagios.nix
+++ b/nixos/tests/nagios.nix
@@ -1,124 +1,120 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "nagios";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ symphorien ];
-    };
+{ lib, ... }:
+{
+  name = "nagios";
+  meta = with lib.maintainers; {
+    maintainers = [ symphorien ];
+  };
 
-    nodes.machine =
-      { lib, ... }:
-      let
-        writer = pkgs.writeShellScript "write" ''
-          set -x
-          echo "$@"  >> /tmp/notifications
-        '';
-      in
-      {
-        # tested service
-        services.sshd.enable = true;
-        # nagios
-        services.nagios = {
-          enable = true;
-          # make state transitions faster
-          extraConfig.interval_length = "5";
-          objectDefs =
-            (map (x: "${pkgs.nagios}/etc/objects/${x}.cfg") [
-              "templates"
-              "timeperiods"
-              "commands"
-            ])
-            ++ [
-              (pkgs.writeText "objects.cfg" ''
-                # notifications are written to /tmp/notifications
-                define command {
-                command_name notify-host-by-file
-                command_line ${writer} "$HOSTNAME is $HOSTSTATE$"
-                }
-                define command {
-                command_name notify-service-by-file
-                command_line ${writer} "$SERVICEDESC$ is $SERVICESTATE$"
-                }
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      writer = pkgs.writeShellScript "write" ''
+        set -x
+        echo "$@"  >> /tmp/notifications
+      '';
+    in
+    {
+      # tested service
+      services.sshd.enable = true;
+      # nagios
+      services.nagios = {
+        enable = true;
+        # make state transitions faster
+        extraConfig.interval_length = "5";
+        objectDefs =
+          (map (x: "${pkgs.nagios}/etc/objects/${x}.cfg") [
+            "templates"
+            "timeperiods"
+            "commands"
+          ])
+          ++ [
+            (pkgs.writeText "objects.cfg" ''
+              # notifications are written to /tmp/notifications
+              define command {
+              command_name notify-host-by-file
+              command_line ${writer} "$HOSTNAME is $HOSTSTATE$"
+              }
+              define command {
+              command_name notify-service-by-file
+              command_line ${writer} "$SERVICEDESC$ is $SERVICESTATE$"
+              }
 
-                # nagios boilerplate
-                define contact {
-                contact_name                    alice
-                alias                           alice
-                host_notifications_enabled      1
-                service_notifications_enabled   1
-                service_notification_period     24x7
-                host_notification_period        24x7
-                service_notification_options    w,u,c,r,f,s
-                host_notification_options       d,u,r,f,s
-                service_notification_commands   notify-service-by-file
-                host_notification_commands      notify-host-by-file
-                email                           foo@example.com
-                }
-                define contactgroup {
-                contactgroup_name   admins
-                alias               Admins
-                members alice
-                }
-                define hostgroup{
-                hostgroup_name  allhosts
-                alias  All hosts
-                }
+              # nagios boilerplate
+              define contact {
+              contact_name                    alice
+              alias                           alice
+              host_notifications_enabled      1
+              service_notifications_enabled   1
+              service_notification_period     24x7
+              host_notification_period        24x7
+              service_notification_options    w,u,c,r,f,s
+              host_notification_options       d,u,r,f,s
+              service_notification_commands   notify-service-by-file
+              host_notification_commands      notify-host-by-file
+              email                           foo@example.com
+              }
+              define contactgroup {
+              contactgroup_name   admins
+              alias               Admins
+              members alice
+              }
+              define hostgroup{
+              hostgroup_name  allhosts
+              alias  All hosts
+              }
 
-                # monitored objects
-                define host {
-                use         generic-host
-                host_name   localhost
-                alias       localhost
-                address     localhost
-                hostgroups  allhosts
-                contact_groups admins
-                # make state transitions faster.
-                max_check_attempts 2
-                check_interval 1
-                retry_interval 1
-                }
-                define service {
-                use                 generic-service
-                host_name           localhost
-                service_description ssh
-                check_command       check_ssh
-                # make state transitions faster.
-                max_check_attempts 2
-                check_interval 1
-                retry_interval 1
-                }
-              '')
-            ];
-        };
+              # monitored objects
+              define host {
+              use         generic-host
+              host_name   localhost
+              alias       localhost
+              address     localhost
+              hostgroups  allhosts
+              contact_groups admins
+              # make state transitions faster.
+              max_check_attempts 2
+              check_interval 1
+              retry_interval 1
+              }
+              define service {
+              use                 generic-service
+              host_name           localhost
+              service_description ssh
+              check_command       check_ssh
+              # make state transitions faster.
+              max_check_attempts 2
+              check_interval 1
+              retry_interval 1
+              }
+            '')
+          ];
       };
+    };
 
-    testScript =
-      { ... }:
-      ''
-        with subtest("ensure sshd starts"):
-            machine.wait_for_unit("sshd.service")
+  testScript = ''
+    with subtest("ensure sshd starts"):
+        machine.wait_for_unit("sshd.service")
 
 
-        with subtest("ensure nagios starts"):
-            machine.wait_for_file("/var/log/nagios/current")
+    with subtest("ensure nagios starts"):
+        machine.wait_for_file("/var/log/nagios/current")
 
 
-        def assert_notify(text):
-            machine.wait_for_file("/tmp/notifications")
-            real = machine.succeed("cat /tmp/notifications").strip()
-            print(f"got {real!r}, expected {text!r}")
-            assert text == real
+    def assert_notify(text):
+        machine.wait_for_file("/tmp/notifications")
+        real = machine.succeed("cat /tmp/notifications").strip()
+        print(f"got {real!r}, expected {text!r}")
+        assert text == real
 
 
-        with subtest("ensure we get a notification when sshd is down"):
-            machine.succeed("systemctl stop sshd")
-            assert_notify("ssh is CRITICAL")
+    with subtest("ensure we get a notification when sshd is down"):
+        machine.succeed("systemctl stop sshd")
+        assert_notify("ssh is CRITICAL")
 
 
-        with subtest("ensure tests can succeed"):
-            machine.succeed("systemctl start sshd")
-            machine.succeed("rm /tmp/notifications")
-            assert_notify("ssh is OK")
-      '';
-  }
-)
+    with subtest("ensure tests can succeed"):
+        machine.succeed("systemctl start sshd")
+        machine.succeed("rm /tmp/notifications")
+        assert_notify("ssh is OK")
+  '';
+}
