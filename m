From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.hddfancontrol: remove
Date: Tue, 04 Mar 2025 15:02:18 +0000
Message-ID: <387029.patch.45782a83b73a@nixpkgs.nixlore.dev>
In-Reply-To: <387029@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029/commits/45782a83b73a3617b695968323d1737a1ac59f47
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2 of hddfancontrol now fetches disk info - namely model - from the passed disks immediately, which /dev/vda does not have.
This is a fatal error that exits the daemon, so the test is no longer possible.
---
 nixos/tests/all-tests.nix     |  1 -
 nixos/tests/hddfancontrol.nix | 51 -----------------------------------
 2 files changed, 52 deletions(-)
 delete mode 100644 nixos/tests/hddfancontrol.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a9b33559d1c7..39cf9a070bf2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -482,7 +482,6 @@ in {
   hbase_2_5 = handleTest ./hbase.nix { package=pkgs.hbase_2_5; };
   hbase_2_4 = handleTest ./hbase.nix { package=pkgs.hbase_2_4; };
   hbase3 = handleTest ./hbase.nix { package=pkgs.hbase3; };
-  hddfancontrol = handleTest ./hddfancontrol.nix {};
   hedgedoc = handleTest ./hedgedoc.nix {};
   herbstluftwm = handleTest ./herbstluftwm.nix {};
   homebox = handleTest ./homebox.nix {};
diff --git a/nixos/tests/hddfancontrol.nix b/nixos/tests/hddfancontrol.nix
deleted file mode 100644
index 159ffacab42e..000000000000
--- a/nixos/tests/hddfancontrol.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "hddfancontrol";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ benley ];
-    };
-
-    nodes.machine =
-      { ... }:
-      {
-        imports = [ ../modules/profiles/minimal.nix ];
-
-        services.hddfancontrol.enable = true;
-        services.hddfancontrol.disks = [ "/dev/vda" ];
-        services.hddfancontrol.pwmPaths = [ "/test/hwmon1/pwm1" ];
-        services.hddfancontrol.extraArgs = [
-          "--pwm-start-value=32"
-          "--pwm-stop-value=0"
-        ];
-
-        systemd.services.hddfancontrol_fixtures = {
-          description = "Install test fixtures for hddfancontrol";
-          serviceConfig = {
-            Type = "oneshot";
-          };
-          script = ''
-            mkdir -p /test/hwmon1
-            echo 255 > /test/hwmon1/pwm1
-            echo 2 > /test/hwmon1/pwm1_enable
-          '';
-          wantedBy = [ "hddfancontrol.service" ];
-          before = [ "hddfancontrol.service" ];
-        };
-
-        systemd.services.hddfancontrol.serviceConfig.ReadWritePaths = "/test";
-      };
-
-    # hddfancontrol.service will fail to start because qemu /dev/vda doesn't have
-    # any thermal interfaces, but it should ensure that fans appear to be running
-    # before it aborts.
-    testScript = ''
-      start_all()
-      machine.wait_for_unit("multi-user.target")
-      machine.succeed("journalctl -eu hddfancontrol.service|grep 'Setting fan speed'")
-      machine.shutdown()
-
-    '';
-
-  }
-)
