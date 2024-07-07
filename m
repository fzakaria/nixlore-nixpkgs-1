From: "Kurt Kilpela" <dev@kurtkilpela.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-boot: add efiBootOptionDescription option
Date: Sun, 07 Jul 2024 20:37:13 +0000
Message-ID: <325347.patch.b37217e3a7ad@nixpkgs.nixlore.dev>
In-Reply-To: <325347@nixpkgs.nixlore.dev>
References: <325347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325347/commits/b37217e3a7ad04d07e5b1c6a7d09757fb82d7993
X-GitHub-Login: kurtkilpela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, `bootctl` will use "Linux Boot Manager" as the boot option description. This is not ideal when dual-booting. In systemd 252, the `--efi-boot-option-description` flag was added to permit custom description text.

When `boot.loader.systemd-boot.efiBootOptionDescription` option is not set, the `--efi-boot-option-description` is not used and `bootctl` is left to use its default value.
---
 .../manual/release-notes/rl-2411.section.md   |  2 ++
 .../systemd-boot/systemd-boot-builder.py      |  5 +++
 .../boot/loader/systemd-boot/systemd-boot.nix | 19 +++++++++++-
 nixos/tests/systemd-boot.nix                  | 31 +++++++++++++++++++
 4 files changed, 56 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index f8730cfc29d6..55b9fbbbc1c7 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -158,6 +158,8 @@
   services.portunus.ldap.package = pkgs.openldap.override { libxcrypt = pkgs.libxcrypt-legacy; };
   ```
 
+- Added `boot.loader.systemd-boot.efiBootOptionDescription`. A user can distinguish different bootloaders, on multi-boot systems with distinct ESP, by setting this option.
+
 - The default value of `services.kubernetes.kubelet.hostname` is now lowercased.
   Explicitly set `kubelet.hostname` to `networking.fqdnOrHostName` to get back
   the old default behavior.
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 694d34d1c059..e92d094d5307 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -32,6 +32,8 @@ CAN_TOUCH_EFI_VARIABLES = "@canTouchEfiVariables@"
 GRACEFUL = "@graceful@"
 COPY_EXTRA_FILES = "@copyExtraFiles@"
 CHECK_MOUNTPOINTS = "@checkMountpoints@"
+EFI_BOOT_OPTION_DESCRIPTION = "@efiBootOptionDescription@"
+SET_EFI_BOOT_OPTION_DESCRIPTION = "@setEfiBootOptionDescription@" == "1"
 
 @dataclass
 class BootSpec:
@@ -283,6 +285,9 @@ def install_bootloader(args: argparse.Namespace) -> None:
     if GRACEFUL == "1":
         bootctl_flags.append("--graceful")
 
+    if SET_EFI_BOOT_OPTION_DESCRIPTION:
+        bootctl_flags.append(f"--efi-boot-option-description={EFI_BOOT_OPTION_DESCRIPTION}")
+
     if os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
         # bootctl uses fopen() with modes "wxe" and fails if the file exists.
         if os.path.exists(LOADER_CONF):
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index e73048dc2ecb..10165bb0c91a 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -38,7 +38,9 @@ let
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
-    inherit (cfg) consoleMode graceful editor;
+    inherit (cfg) consoleMode graceful editor efiBootOptionDescription;
+
+    setEfiBootOptionDescription = cfg.efiBootOptionDescription != null;
 
     inherit (efi) efiSysMountPoint canTouchEfiVariables;
 
@@ -317,6 +319,21 @@ in {
       '';
     };
 
+    efiBootOptionDescription = mkOption {
+      default = null;
+      type = types.nullOr types.str;
+      description = ''
+        Invoke `bootctl` with the `--efi-boot-option-description` option,
+        which specifies the boot entry name.
+
+        This option allows a user to distinguish between separate bootloaders
+        on multi-boot systems.
+
+        The UEFI standard defines the use of UCS-2 strings. Using invalid UCS-2
+        codepoints is a bad idea.
+      '';
+    };
+
   };
 
   config = mkIf cfg.enable {
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 54c380602bd4..451d764bcecc 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -469,4 +469,35 @@ in
         machine.wait_for_unit("multi-user.target")
       '';
     };
+
+  efiBootOptionDescription =
+  let
+    description = "NixOS Test Boot Manager";
+  in
+  makeTest  {
+      name = "systemd-boot-efi-boot-option-description";
+      meta.maintainers = with pkgs.lib.maintainers; [ kurtkilpela ];
+
+      nodes.machine = {
+        imports = [ common ];
+        boot.loader.systemd-boot.efiBootOptionDescription = description;
+      };
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
+        machine.succeed("grep 'sort-key nixos' /boot/loader/entries/nixos-generation-1.conf")
+
+        # Ensure we actually booted using systemd-boot
+        # Magic number is the vendor UUID used by systemd-boot.
+        machine.succeed(
+          "test -e /sys/firmware/efi/efivars/LoaderEntrySelected-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
+        )
+
+        # "bootctl install" should have created an EFI entry with the manually defined name
+        machine.succeed('efibootmgr | grep "${description}"')
+     '';
+   };
 }
