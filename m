From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/systemd-hardening: init, test systemd hardening by checking exposure on a basic service
Date: Thu, 30 Jan 2025 11:55:53 +0000
Message-ID: <377958.patch.865bce3b5559@nixpkgs.nixlore.dev>
In-Reply-To: <377958@nixpkgs.nixlore.dev>
References: <377958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377958/commits/865bce3b5559f111f38ebae86b8a5440ad1c5c99
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/systemd-hardening.nix | 32 +++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/tests/systemd-hardening.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4dfc0e1e7831..e2f28e5203fd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1028,6 +1028,7 @@ in {
   systemd-cryptenroll = handleTest ./systemd-cryptenroll.nix {};
   systemd-credentials-tpm2 = handleTest ./systemd-credentials-tpm2.nix {};
   systemd-escaping = handleTest ./systemd-escaping.nix {};
+  systemd-hardening = handleTest ./systemd-hardening.nix {};
   systemd-initrd-bridge = handleTest ./systemd-initrd-bridge.nix {};
   systemd-initrd-btrfs-raid = handleTest ./systemd-initrd-btrfs-raid.nix {};
   systemd-initrd-luks-fido2 = handleTest ./systemd-initrd-luks-fido2.nix {};
diff --git a/nixos/tests/systemd-hardening.nix b/nixos/tests/systemd-hardening.nix
new file mode 100644
index 000000000000..86cf9cca20b4
--- /dev/null
+++ b/nixos/tests/systemd-hardening.nix
@@ -0,0 +1,32 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+
+  {
+    name = "systemd-misc";
+
+    nodes.machine =
+      { pkgs, lib, ... }:
+      {
+
+        systemd.services.unprivileged_service = {
+          lockdownByDefault = true;
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            ExecStart = lib.getExe pkgs.hello;
+            Type = "oneshot";
+            RemainAfterExit = "yes";
+          };
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+
+      with subtest("unprivileged service executed successfully"):
+          machine.succeed("systemctl status unprivileged_service")
+
+      with subtest("unprivileged service analysis comes back with low exposure"):
+          machine.succeed("${lib.getExe' pkgs.diffutils "diff"} -u <((systemd-analyze security unprivileged_service.service --json pretty --no-pager | ${lib.getExe pkgs.jq} '[.[] | select(.exposure != null and .set == false ) | (.exposure | tonumber) ] | add - 1 < 3')) <(echo true)")
+    '';
+  }
+)
