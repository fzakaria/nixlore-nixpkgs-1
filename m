From: "Noah Thornton" <noahthornton@utexas.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Tue, 06 Feb 2024 07:27:36 +0000
Message-ID: <286672.patch.af8b50822376@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672/commits/af8b508223764d41af4517088215696ca77a1935
X-GitHub-Login: noah-thor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-boot configuration lacks the ability to remember the
last used choice. This feature is included with systemd-boot via the
`default @saved` option, which saves the last choice into an EFI
variable. Having this option is useful for when users have mutliple OSes
installed on a single machine but the boot loader is managed by nix-os.
---
 .../systemd-boot/systemd-boot-builder.py      |  8 +++++-
 .../boot/loader/systemd-boot/systemd-boot.nix | 19 ++++++++++++++
 nixos/tests/systemd-boot.nix                  | 26 +++++++++++++++++++
 3 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 421fde5b07af..012590ab8fd8 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -34,6 +34,7 @@ GRACEFUL = "@graceful@"
 COPY_EXTRA_FILES = "@copyExtraFiles@"
 CHECK_MOUNTPOINTS = "@checkMountpoints@"
 STORE_DIR = "@storeDir@"
+REMEMBER_LAST_CHOICE = "@rememberLastChoice"
 
 @dataclass
 class BootSpec:
@@ -103,7 +104,12 @@ def generation_conf_filename(profile: str | None, generation: int, specialisatio
 def write_loader_conf(profile: str | None, generation: int, specialisation: str | None) -> None:
     with open(f"{LOADER_CONF}.tmp", 'w') as f:
         f.write(f"timeout {TIMEOUT}\n")
-        f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
+        if REMEMBER_LAST_CHOICE != "":
+            default_setting = generation_conf_filename(profile, generation, specialisation)
+        else:
+            default_setting = "@saved"
+        f.write("default %s\n" % default_setting)
+
         if not EDITOR:
             f.write("editor 0\n")
         if REBOOT_FOR_BITLOCKER:
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index e5080bd8d191..ee8b37cda7ce 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -515,6 +515,20 @@ in
         )
       );
     };
+
+    rememberLastChoice = mkOption {
+      default = false;
+
+      type = types.bool;
+
+      description = ''
+        Remembers the last chosen systemd-boot entry. For example, given entries A and B. If B is
+        is selected, next boot B will automatically be highlighted instead of the latest generation.
+        This is done by setting `default @saved` within the systemd-boot config.
+
+        This option will not work properly unless `boot.loader.canTouchEfiVariables = true`
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -553,6 +567,11 @@ in
           assertion = hasSuffix ".conf" filename;
           message = "boot.loader.systemd-boot.extraEntries.${lib.strings.escapeNixIdentifier filename} is invalid: entries must have a .conf file extension";
         }
+        {
+          assertion =
+            config.boot.loader.systemd-boot.rememberlastchoice -> config.boot.loader.efi.cantouchefivariables;
+          message = "systemd-boot rememberlastchoice requires mutable efi variables.";
+        }
       ]) (builtins.attrNames cfg.extraEntries)
       ++ concatMap (filename: [
         {
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 570cd6b93409..3e05e2755591 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -598,4 +598,30 @@ in
       machine.wait_for_unit("multi-user.target")
     '';
   };
+
+  rememberLastChoice = makeTest {
+    name = "systemd-remember-last-choice";
+    meta.maintainers = with pkgs.lib.maintainers; [ noar-t ];
+    nodes.machine =
+      { pkgs, lib, ... }:
+      {
+        imports = [ common ];
+        boot.loader.systemd-boot.rememberLastChoice = true;
+
+      };
+
+    testScript =
+      { nodes, ... }:
+      ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed(
+            "test -e /boot/loader/loader.conf"
+        )
+        machine.succeed(
+            "grep -q '@saved' /boot/loader.conf"
+        )
+      '';
+  };
 }
