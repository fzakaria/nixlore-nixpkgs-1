From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Stage 2 verification module.
Date: Mon, 11 Dec 2023 16:47:16 +0000
Message-ID: <273593.patch.65045b1dbce7@nixpkgs.nixlore.dev>
In-Reply-To: <273593@nixpkgs.nixlore.dev>
References: <273593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273593/commits/65045b1dbce71e179473ab30eaa18437011c8681
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/system/boot/initrd-verify.nix | 46 +++++++++++++++++++
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/initrd-verify.nix               | 50 +++++++++++++++++++++
 nixos/tests/initrd-verify.pub               |  1 +
 nixos/tests/initrd-verify.secret            |  1 +
 6 files changed, 100 insertions(+)
 create mode 100644 nixos/modules/system/boot/initrd-verify.nix
 create mode 100644 nixos/tests/initrd-verify.nix
 create mode 100644 nixos/tests/initrd-verify.pub
 create mode 100644 nixos/tests/initrd-verify.secret

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00da63992951..e9478c3a8a4f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1418,6 +1418,7 @@
   ./system/boot/initrd-network.nix
   ./system/boot/initrd-openvpn.nix
   ./system/boot/initrd-ssh.nix
+  ./system/boot/initrd-verify.nix
   ./system/boot/kernel.nix
   ./system/boot/kexec.nix
   ./system/boot/loader/efi.nix
diff --git a/nixos/modules/system/boot/initrd-verify.nix b/nixos/modules/system/boot/initrd-verify.nix
new file mode 100644
index 000000000000..3e75abf4c666
--- /dev/null
+++ b/nixos/modules/system/boot/initrd-verify.nix
@@ -0,0 +1,46 @@
+{ lib, config, ... }: let
+  cfg = config.boot.initrd.verify;
+  nix = config.nix.package;
+in {
+  options.boot.initrd.verify = {
+    enable = lib.mkEnableOption "verifying the stage 2 closure during initrd";
+    trustedPublicKeys = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      description = lib.mdDoc "Keys to verify the closure against.";
+    };
+    sigsNeeded = lib.mkOption {
+      type = lib.types.int;
+      description = lib.mdDoc "Number of signatures required.";
+      default = 1;
+    };
+    signing = {
+      enable = lib.mkEnableOption "signing the system profiles when configuring the boot loader";
+      keyFile = lib.mkOption {
+        type = lib.types.path;
+        description = lib.mdDoc "Path to the signing key.";
+        example = "/run/keys/signing-key";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.initrd = {
+      systemd.storePaths = [ "${nix}/bin/nix" ];
+      systemd.services.verify-store = {
+        requiredBy = [ "initrd-nixos-activation.service" ];
+        before = [ "initrd-nixos-activation.service" ];
+        requires = [ "initrd-fs.target" ];
+        after = [ "initrd-fs.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${nix}/bin/nix --experimental-features nix-command verify -r --store /sysroot --trusted-public-keys \"${lib.concatStringsSep " " cfg.trustedPublicKeys}\" ${if cfg.sigsNeeded == 0 then "--no-trust" else "--sigs-needed " + toString cfg.sigsNeeded} \${NIXOS_SYSTEM_CLOSURE}";
+        };
+      };
+    };
+
+    boot.loader.systemd-boot.extraInstallCommands = lib.mkIf cfg.signing.enable ''
+      echo Signing system generations
+      nix --experimental-features nix-command store sign -k ${toString cfg.signing.keyFile} -r /nix/var/nix/profiles/system*
+    '';
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f44fcfcf54ab..d78bb17b31a2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -403,6 +403,7 @@ in {
   initrdNetwork = handleTest ./initrd-network.nix {};
   initrd-secrets = handleTest ./initrd-secrets.nix {};
   initrd-secrets-changing = handleTest ./initrd-secrets-changing.nix {};
+  initrd-verify = handleTest ./initrd-verify.nix {};
   input-remapper = handleTest ./input-remapper.nix {};
   inspircd = handleTest ./inspircd.nix {};
   installer = handleTest ./installer.nix {};
diff --git a/nixos/tests/initrd-verify.nix b/nixos/tests/initrd-verify.nix
new file mode 100644
index 000000000000..eaa12519380f
--- /dev/null
+++ b/nixos/tests/initrd-verify.nix
@@ -0,0 +1,50 @@
+import ./make-test-python.nix ({ ... }: {
+  name = "initrd-verify";
+
+  nodes.machine = {
+    boot.initrd.systemd.enable = true;
+    boot.initrd.verify = {
+      enable = true;
+      trustedPublicKeys = [(builtins.readFile ./initrd-verify.pub)];
+      signing = {
+        enable = true;
+        keyFile = "${./initrd-verify.secret}";
+      };
+    };
+
+    # We want to detect failure in stage 1 ourselves.
+    testing.initrdBackdoor = true;
+    boot.initrd.systemd.services.panic-on-fail.enable = false;
+
+    virtualisation.useBootLoader = true;
+    virtualisation.useEFIBoot = true;
+    boot.loader.timeout = 0;
+    boot.loader.systemd-boot.enable = true;
+  };
+
+  testScript = ''
+    machine.switch_root()
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed(
+        "mount -o remount,rw /nix/store",
+        # Invalidate a dependency (systemd) to verify recursion
+        "echo invalidate > /run/current-system/systemd/invalidated",
+        "sync",
+    )
+    machine.shutdown()
+    machine.start()
+    def check_failed(_) -> bool:
+        info = machine.get_unit_info("verify-store.service")
+        state = info["ActiveState"]
+        if state == "failed":
+            return True
+        else:
+            status, jobs = machine.systemctl("list-jobs --full 2>&1")
+            if "No jobs" in jobs:
+                raise Exception('verify-store.service never failed as it should have.')
+            else:
+                return False
+    with machine.nested("Waiting for verification to fail"):
+        retry(check_failed)
+  '';
+})
diff --git a/nixos/tests/initrd-verify.pub b/nixos/tests/initrd-verify.pub
new file mode 100644
index 000000000000..381d65143773
--- /dev/null
+++ b/nixos/tests/initrd-verify.pub
@@ -0,0 +1 @@
+not-secret:mS/WQyNhrsO6hMN/3IwbSoIda/DCaKkD1lJpC+II2eY=
\ No newline at end of file
diff --git a/nixos/tests/initrd-verify.secret b/nixos/tests/initrd-verify.secret
new file mode 100644
index 000000000000..0483b4114ad6
--- /dev/null
+++ b/nixos/tests/initrd-verify.secret
@@ -0,0 +1 @@
+not-secret:0f9ZmCOeRdEa5HitWkOOfQDJQcrif06V+apZpSSHJ/WZL9ZDI2Guw7qEw3/cjBtKgh1r8MJoqQPWUmkL4gjZ5g==
\ No newline at end of file
