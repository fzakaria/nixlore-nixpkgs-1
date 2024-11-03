From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests: add systemd-autostart
Date: Sun, 03 Nov 2024 13:15:25 +0000
Message-ID: <353371.patch.fc744ac8ad4a@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371/commits/fc744ac8ad4a9230e29b105ceeaf4ed73761efba
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/systemd-autostart.nix | 49 +++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/tests/systemd-autostart.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8b674bfb7342..fd8125560152 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -974,6 +974,7 @@ in {
   sysinit-reactivation = runTest ./sysinit-reactivation.nix;
   systemd = handleTest ./systemd.nix {};
   systemd-analyze = handleTest ./systemd-analyze.nix {};
+  systemd-autostart = handleTest ./systemd-autostart.nix {};
   systemd-binfmt = handleTestOn ["x86_64-linux"] ./systemd-binfmt.nix {};
   systemd-boot = handleTest ./systemd-boot.nix {};
   systemd-bpf = handleTest ./systemd-bpf.nix {};
diff --git a/nixos/tests/systemd-autostart.nix b/nixos/tests/systemd-autostart.nix
new file mode 100644
index 000000000000..d22bbbf9c9e6
--- /dev/null
+++ b/nixos/tests/systemd-autostart.nix
@@ -0,0 +1,49 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "systemd-autostart";
+    meta.maintainers = [ lib.maintainers.lucasew ];
+
+    nodes.demo =
+      { pkgs, config, ... }:
+      {
+        systemd.services.test-system = {
+          script = "echo hello world";
+          autoStart = true;
+        };
+        systemd.services.test-system-empty = {
+          script = "echo hello world";
+        };
+        systemd.user.services.test-user = {
+          script = "echo hello world";
+          autoStart = true;
+        };
+        systemd.user.services.test-user-empty = {
+          script = "echo hello world";
+        };
+
+        assertions = [
+          {
+            assertion = config.systemd.services.test-system.wantedBy == [ "multi-user.target" ];
+            message = "Bug in autoStart: wantedBy for system unit is not multi-user.target only";
+          }
+          {
+            assertion = config.systemd.user.services.test-user.wantedBy == [ "default.target" ];
+            message = "Bug in autoStart: wantedBy for user unit is not default.target only";
+          }
+          {
+            assertion = config.systemd.services.test-system-empty.wantedBy == [ ];
+            message = "Bug in autoStart: wantedBy for system unit and no autoStart should be empty";
+          }
+          {
+            assertion = config.systemd.user.services.test-user-empty.wantedBy == [ ];
+            message = "Bug in autoStart: wantedBy for user unit and no autoStart should be empty";
+          }
+        ];
+      };
+
+    testScript = ''
+      # Doesn't matter, evaluation OK == runtime OK
+    '';
+  }
+)
