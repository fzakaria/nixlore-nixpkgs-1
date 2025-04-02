From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/nixos-test-driver/unit-active-state: init
Date: Wed, 02 Apr 2025 23:46:39 +0000
Message-ID: <395622.patch.1c4bf04a5a31@nixpkgs.nixlore.dev>
In-Reply-To: <395622@nixpkgs.nixlore.dev>
References: <395622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395622/commits/1c4bf04a5a31cedb23e2c72f16ed379bd8a5f71f
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 .../nixos-test-driver/unit-active-state.nix   | 57 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 nixos/tests/nixos-test-driver/unit-active-state.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0d75a616e23a..9cd1f59b2582 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -163,6 +163,7 @@ in
           [[ 143 = $(cat $failed/testBuildFailure.exit) ]]
           touch $out
         '';
+    unit-active-state = runTest ./nixos-test-driver/unit-active-state.nix;
   };
 
   # NixOS vm tests and non-vm unit tests
diff --git a/nixos/tests/nixos-test-driver/unit-active-state.nix b/nixos/tests/nixos-test-driver/unit-active-state.nix
new file mode 100644
index 000000000000..5c926b555bc7
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/unit-active-state.nix
@@ -0,0 +1,57 @@
+{
+  name = "nixos-test-driver.unit-active-state";
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      systemd.services.test = {
+        serviceConfig.Type = "notify-reload";
+        path = [ pkgs.systemd ];
+        script = ''
+          set -x
+          startup() {
+            sleep 5
+            systemd-notify --ready --status="Started up"
+          }
+
+          process() {
+            systemd-notify --status="Processing"
+            sleep 5
+          }
+
+          reload() {
+            reloading=0
+            systemd-notify --reloading --status="Reloading"
+            sleep 5
+            systemd-notify --ready --status="Reloaded"
+            sleep 5
+          }
+
+          stop() {
+            systemd-notify --stop --status="Stopping"
+            sleep 5
+            exit 1
+          }
+
+          trap reload SIGHUP
+          trap stop SIGTERM
+
+          startup
+          while true; do
+            process
+          done
+        '';
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit_active_state("test.service", "inactive", timeout=10)
+    machine.succeed("systemctl start --no-block test.service")
+    machine.wait_for_unit_active_state("test.service", "activating", timeout=10)
+    machine.wait_for_unit_active_state("test.service", "active", timeout=10)
+    machine.succeed("systemctl reload --no-block test.service")
+    machine.wait_for_unit_active_state("test.service", "reloading", timeout=10)
+    machine.wait_for_unit_active_state("test.service", "active")
+    machine.succeed("systemctl stop --no-block test.service", timeout=10)
+    machine.wait_for_unit_active_state("test.service", "deactivating", timeout=10)
+    machine.wait_for_unit_active_state("test.service", "failed", timeout=10)
+  '';
+}
