From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Test cmdline systemd credentials
Date: Tue, 27 May 2025 19:58:50 +0000
Message-ID: <411514.patch.dcbc7c791fe5@nixpkgs.nixlore.dev>
In-Reply-To: <411514@nixpkgs.nixlore.dev>
References: <411514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411514/commits/dcbc7c791fe5c3048ae18af8f01dee5eac312fba
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/systemd-credentials-cmdline.nix | 24 +++++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix  |  1 +
 3 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/systemd-credentials-cmdline.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dd1a099ac1f2..72792faae60e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1291,6 +1291,7 @@ in
   systemd-confinement = handleTest ./systemd-confinement { };
   systemd-coredump = runTest ./systemd-coredump.nix;
   systemd-cryptenroll = runTest ./systemd-cryptenroll.nix;
+  systemd-credentials-cmdline = runTest ./systemd-credentials-cmdline.nix;
   systemd-credentials-tpm2 = runTest ./systemd-credentials-tpm2.nix;
   systemd-escaping = runTest ./systemd-escaping.nix;
   systemd-initrd-bridge = runTest ./systemd-initrd-bridge.nix;
diff --git a/nixos/tests/systemd-credentials-cmdline.nix b/nixos/tests/systemd-credentials-cmdline.nix
new file mode 100644
index 000000000000..6ab0e3c87420
--- /dev/null
+++ b/nixos/tests/systemd-credentials-cmdline.nix
@@ -0,0 +1,24 @@
+{ ... }:
+{
+  name = "systemd-credentials-cmdline";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      boot.kernelParams = [ "systemd.set_credential=foo.bar:baz" ];
+      boot.initrd.systemd.enable = true;
+      systemd.services.read-credential = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ImportCredential = "foo.bar";
+          ExecStart = [ "${pkgs.coreutils}/bin/cat \${CREDENTIALS_DIRECTORY}/foo.bar" ];
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("read-credential.service")
+  '';
+}
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 0d1dbb6eba33..56639c1e112a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -938,6 +938,7 @@ stdenv.mkDerivation (finalAttrs: {
             systemd-confinement
             systemd-coredump
             systemd-cryptenroll
+            systemd-credentials-cmdline
             systemd-credentials-tpm2
             systemd-escaping
             systemd-initrd-btrfs-raid
