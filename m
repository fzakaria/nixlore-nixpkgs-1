From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: clear the notify state when a container starts again
Date: Sat, 12 Dec 2026 14:25:52 +0000
Message-ID: <601372.patch.1e93aa00ffdd@nixpkgs.nixlore.dev>
In-Reply-To: <601372@nixpkgs.nixlore.dev>
References: <601372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601372/commits/1e93aa00ffdd09b109b44c886545aee074857bdf
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After `shutdown()` and `start()`, `NspawnMachine` kept the ready flag, the leader PID and the cached `get_systemd_process` of the old container. Commands then went to the PID of the stopped container and failed with `nsenter: cannot open /proc/<pid>/ns/cgroup`. `start()` now clears this state.

The `nixos-test-driver.nspawn-restart` test restarts a container and runs a command in it.

Assisted-by: Claude:claude-fable-5-2
---
 .../src/test_driver/machine/__init__.py       |  6 ++++++
 nixos/tests/all-tests.nix                     |  1 +
 .../nixos-test-driver/nspawn-restart.nix      | 21 +++++++++++++++++++
 3 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/nixos-test-driver/nspawn-restart.nix

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 93d2c42e2e29..1539c6ff280c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -2169,6 +2169,12 @@ class NspawnMachine(BaseMachine):
         self.machine_sock = socket.socket(family=socket.AF_UNIX, type=socket.SOCK_DGRAM)
         self.machine_sock.bind(str(self.machine_sock_path))
 
+        # A restart starts a new PID 1. Clear the state of the previous one.
+        with self._notify_lock:
+            self._notify_ready = False
+            self._notify_leader_pid = None
+        self.__dict__.pop("get_systemd_process", None)
+
         self.process = subprocess.Popen(
             [self.start_command],
             cwd=self.state_dir,
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..0cf1a45a1375 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -200,6 +200,7 @@ in
     containers = runTest ./nixos-test-driver/containers.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
+    nspawn-restart = runTest ./nixos-test-driver/nspawn-restart.nix;
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
     console-timeout = runTest ./nixos-test-driver/console-timeout.nix;
diff --git a/nixos/tests/nixos-test-driver/nspawn-restart.nix b/nixos/tests/nixos-test-driver/nspawn-restart.nix
new file mode 100644
index 000000000000..83bcc0e54118
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/nspawn-restart.nix
@@ -0,0 +1,21 @@
+# Make sure that a container that starts again gets commands in the new
+# container, not in the PID 1 of the container that stopped.
+{ ... }:
+{
+  name = "nspawn-restart";
+
+  containers.machine = { };
+
+  testScript = # python
+    ''
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("touch /run/marker")
+      machine.shutdown()
+
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      # `/run` is a tmpfs, thus the marker is only in the old container.
+      machine.succeed("test ! -e /run/marker")
+    '';
+}
