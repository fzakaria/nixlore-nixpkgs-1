From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: use `--pipe` instead of `--pty`
Date: Mon, 23 Oct 2023 17:15:19 +0000
Message-ID: <262985.patch.85c576d9f22a@nixpkgs.nixlore.dev>
In-Reply-To: <262985@nixpkgs.nixlore.dev>
References: <262985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262985/commits/85c576d9f22a92f01ad4848286d4a308ff0cbd34
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accordingly to `systemd-run` manpage, `--pty` is to be used by running
programs that expect interactive user input/output usage. This is not
the case of `switch-to-configuration` script.

One issue of using `--pty` is that it will fail in case the user is not
running the command inside a terminal, see issue #262686.

This commit changes `system-run` call to use `--pipe` flag instead.
`--pipe` will inherit the standard input/output/error from `systemd-run`
itself, instead of terminal like `--pty`. This should fix the issue of
running `nixos-rebuild switch` in non-terminal use cases.

We also add `--scope` flag (and remove `--service-type` since it would
be ignored), that will create a scoped service that will be inherited by
`systemd-run` itself instead of service manager.

Fix #262686.
---
 nixos/tests/nixos-rebuild-install-bootloader.nix      | 4 ++--
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
index 3ade90ea24a7..3561897b691d 100644
--- a/nixos/tests/nixos-rebuild-install-bootloader.nix
+++ b/nixos/tests/nixos-rebuild-install-bootloader.nix
@@ -60,8 +60,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       # Need to run `nixos-rebuild` twice because the first run will install
       # GRUB anyway
       with subtest("Switch system again and install bootloader"):
-          result = machine.succeed("nixos-rebuild switch --install-bootloader")
-          # install-grub2.pl messages
+          result = machine.succeed("nixos-rebuild switch --install-bootloader 2>&1")
+          # install-grub.pl messages
           assert "updating GRUB 2 menu..." in result
           assert "installing the GRUB 2 boot loader on /dev/vda..." in result
           # GRUB message
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 9e75db6d27b5..4616a861b576 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -662,10 +662,10 @@ if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" =
         "-E" "NIXOS_INSTALL_BOOTLOADER"
         "--collect"
         "--no-ask-password"
-        "--pty"
+        "--pipe"
         "--quiet"
         "--same-dir"
-        "--service-type=exec"
+        "--scope"
         "--unit=nixos-rebuild-switch-to-configuration"
         "--wait"
     )
