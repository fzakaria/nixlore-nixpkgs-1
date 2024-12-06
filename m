From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tee-supplicant: add tee-supplicant module
Date: Fri, 06 Dec 2024 02:58:03 +0000
Message-ID: <362293.patch.633a5c32b240@nixpkgs.nixlore.dev>
In-Reply-To: <362293@nixpkgs.nixlore.dev>
References: <362293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362293/commits/633a5c32b240a9021482a1da6d11a7064e26037d
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tee-supplicant is a program that interacts with OP-TEE OS and allows
loading trusted applications at runtime (among other things). There is
an `optee` test included that uses the pkcs11 trusted application (in
upstream OP-TEE OS), loads it during system startup via tee-supplicant,
and uses `pkcs11-tool` to list available token slots.
---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/misc/tee-supplicant/default.nix  | 69 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/optee.nix                         | 52 ++++++++++++++
 5 files changed, 125 insertions(+)
 create mode 100644 nixos/modules/services/misc/tee-supplicant/default.nix
 create mode 100644 nixos/tests/optee.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index e8879e746a03..702df047a158 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -58,6 +58,8 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   [gitlab:sequoia-pgp/sequoia](https://gitlab.com/sequoia-pgp/sequoia) were
   removed long ago.
 
+- [tee-supplicant](https://github.com/OP-TEE/optee_client), a userspace supplicant for OP-TEE OS. Available as [services.tee-supplicant](#opt-services.tee-supplicant.enable).
+
 - `writeTextFile` requires `executable` to be boolean now, values like `null`
   or `""` will fail to evaluate now.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eaff9dc318df..957c8b2190ac 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -867,6 +867,7 @@
   ./services/misc/taskserver
   ./services/misc/taskchampion-sync-server.nix
   ./services/misc/tautulli.nix
+  ./services/misc/tee-supplicant
   ./services/misc/tiddlywiki.nix
   ./services/misc/tp-auto-kbbl.nix
   ./services/misc/turn-rs.nix
diff --git a/nixos/modules/services/misc/tee-supplicant/default.nix b/nixos/modules/services/misc/tee-supplicant/default.nix
new file mode 100644
index 000000000000..ea79efd4a876
--- /dev/null
+++ b/nixos/modules/services/misc/tee-supplicant/default.nix
@@ -0,0 +1,69 @@
+{ config, pkgs, lib, ... }:
+let
+  cfg = config.services.tee-supplicant;
+
+  taDir = "optee_armtz";
+
+  trustedApplications = pkgs.linkFarm "runtime-trusted-applications" (map
+    (ta:
+      let
+        # This is safe since we are using it as the path value, so the context
+        # will still ensure that this nix store path exists on the running
+        # system.
+        taFile = builtins.baseNameOf (builtins.unsafeDiscardStringContext ta);
+      in
+      {
+        name = "lib/${taDir}/${taFile}";
+        path = ta;
+      })
+    cfg.trustedApplications);
+in
+{
+  options.services.tee-supplicant = {
+    enable = lib.mkEnableOption (lib.mdDoc "OP-TEE userspace supplicant");
+
+    package = lib.mkPackageOptionMD pkgs "optee-client" { };
+
+    trustedApplications = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      description = lib.mdDoc ''
+        A list of full paths to trusted applications that will be loaded at
+        runtime by tee-supplicant.
+      '';
+    };
+
+    pluginPath = lib.mkOption {
+      type = lib.types.path;
+      default = "/run/current-system/sw/lib/tee-supplicant/plugins";
+      description = lib.mdDoc ''
+        The directory where plugins will be loaded from on startup.
+      '';
+    };
+
+    reeFsParentPath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/tee";
+      description = lib.mdDoc ''
+        The directory where the secure filesystem will be stored in the rich
+        execution environment (REE FS).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = lib.mkIf (cfg.trustedApplications != [ ]) {
+      systemPackages = [ trustedApplications ];
+      pathsToLink = [ "/lib/${taDir}" ];
+    };
+
+    systemd.services.tee-supplicant = {
+      description = "Userspace supplicant for OPTEE-OS";
+      serviceConfig = {
+        ExecStart = "${lib.getBin cfg.package}/bin/tee-supplicant --ta-dir ${taDir} --fs-parent-path ${cfg.reeFsParentPath} --plugin-path ${cfg.pluginPath}";
+        Restart = "always";
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fae441d28e20..b58e0844542d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -760,6 +760,7 @@ in {
   openvscode-server = handleTest ./openvscode-server.nix {};
   open-webui = runTest ./open-webui.nix;
   openvswitch = runTest ./openvswitch.nix;
+  optee = handleTestOn ["aarch64-linux"] ./optee.nix {};
   orangefs = handleTest ./orangefs.nix {};
   os-prober = handleTestOn ["x86_64-linux"] ./os-prober.nix {};
   osquery = handleTestOn ["x86_64-linux"] ./osquery.nix {};
diff --git a/nixos/tests/optee.nix b/nixos/tests/optee.nix
new file mode 100644
index 000000000000..d97105adbd54
--- /dev/null
+++ b/nixos/tests/optee.nix
@@ -0,0 +1,52 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "optee";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ jmbaur ];
+  };
+
+  nodes.machine = { config, pkgs, ... }:
+    let
+      inherit (pkgs) armTrustedFirmwareQemu opteeQemuAarch64 ubootQemuAarch64;
+      bios = armTrustedFirmwareQemu.override {
+        extraMakeFlags = [
+          "SPD=opteed"
+          "BL32=${opteeQemuAarch64}/tee-header_v2.bin"
+          "BL32_EXTRA1=${opteeQemuAarch64}/tee-pager_v2.bin"
+          "BL32_EXTRA2=${opteeQemuAarch64}/tee-pageable_v2.bin"
+          "BL33=${ubootQemuAarch64}/u-boot.bin"
+          "all"
+          "fip"
+        ];
+        filesToInstall = [ "build/qemu/release/bl1.bin" "build/qemu/release/fip.bin" ];
+        postInstall = ''
+          dd if=$out/bl1.bin of=$out/bios.bin bs=4096 conv=notrunc
+          dd if=$out/fip.bin of=$out/bios.bin seek=64 bs=4096 conv=notrunc
+        '';
+      };
+    in
+    {
+      virtualisation = {
+        inherit bios;
+        cores = 2;
+        qemu.options = [ "-machine virt,secure=on,accel=tcg,gic-version=2" "-cpu cortex-a57" ];
+      };
+
+      boot.loader.grub.enable = false;
+      boot.loader.generic-extlinux-compatible.enable = true;
+
+      services.tee-supplicant = {
+        enable = true;
+        trustedApplications = [
+          # pkcs11 trusted application
+          "${opteeQemuAarch64.devkit}/ta/fd02c9da-306c-48c7-a49c-bbd827ae86ee.ta"
+        ];
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("tee-supplicant.service")
+    out = machine.succeed("${pkgs.opensc}/bin/pkcs11-tool --module ${lib.getLib pkgs.optee-client}/lib/libckteec.so --list-token-slots")
+    if out.find("OP-TEE PKCS11 TA") < 0:
+        raise Exception("optee pkcs11 token not found")
+  '';
+})
