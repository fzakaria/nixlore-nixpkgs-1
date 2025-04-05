From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/selinux: init
Date: Sat, 05 Apr 2025 01:35:31 +0000
Message-ID: <396177.patch.9fca8ff71604@nixpkgs.nixlore.dev>
In-Reply-To: <396177@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177/commits/9fca8ff71604aeec7eaf5d776c480cf90aa631f6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/selinux.nix   | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 nixos/tests/selinux.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c6926aaeb901..644eb27a85f4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1237,6 +1237,7 @@ in
   seafile = runTest ./seafile.nix;
   searx = runTest ./searx.nix;
   seatd = runTest ./seatd.nix;
+  selinux = runTest ./selinux.nix;
   send = runTest ./send.nix;
   service-runner = runTest ./service-runner.nix;
   servo = runTest ./servo.nix;
diff --git a/nixos/tests/selinux.nix b/nixos/tests/selinux.nix
new file mode 100644
index 000000000000..225e1f882e7b
--- /dev/null
+++ b/nixos/tests/selinux.nix
@@ -0,0 +1,33 @@
+{ lib, ... }:
+{
+  name = "selinux";
+  meta.maintainers = with lib.maintainers; [
+    RossComputerGuy
+    numinit
+  ];
+
+  nodes.machine =
+    { ... }:
+    {
+      security.selinux = {
+        enable = true;
+        policyVersion = 33;
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+      machine.wait_for_unit("default.target")
+
+      # Checks if SELinux is actually enabled
+      machine.succeed("selinuxenabled")
+
+      # Checks if we're in the right mode
+      machine.succeed("getenforce | tr '[:upper:]' '[:lower:]' | grep ${nodes.machine.security.selinux.mode}")
+
+      # Ensure the policy versions match
+      machine.succeed("policyvers | grep ${toString nodes.machine.security.selinux.policyVersion}")
+    '';
+}
