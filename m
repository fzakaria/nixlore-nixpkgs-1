From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild: capture the switch output to the journal
Date: Sun, 11 Feb 2024 08:36:48 +0000
Message-ID: <287968.patch.9a3b927cb650@nixpkgs.nixlore.dev>
In-Reply-To: <287968@nixpkgs.nixlore.dev>
References: <287968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287968/commits/9a3b927cb6501c295a3f2f3235aeae1ffae4cc70
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nixos-rebuild switch runs switch-to-configuration attached to
the user's terminal, but under systemd-run. This is great and helps take
the switch to completion if the terminal vanishes, but it does not log
the switch output itself to the journal because it is passed straight
through to the terminal. We cannot stop using --pty mode, because some
users do use stdin in their configuration switch scripts.

A while ago I really screwed up my configuration and it killed my entire
desktop session when I switched. There was no log of what it did,
besides guessing at which service changes were its fault while looking
at the journal afterwards.

Fortunately, there is an ancient Unix utility called script(1) (today,
in the util-linux package) which makes digital logs of your
teletypewriter printouts as files, so you can `grep` them without having
to pore over a large stack of folded paper by hand! What a labour
saving!

This is exactly what we want, if the file in question is a pipe to
systemd-cat, and it just takes some clever wrapping with a little bash
script to shell-quote the command losslessly, so we can stick it in
front of the configuration switch.

Arguably logging systemd-run pty mode could be a reasonable feature to
include in systemd, but we already depend on util-linux for
switch-to-configuration and can compose together something that works
today.
---
 .../manual/release-notes/rl-2405.section.md   |  3 +++
 .../activation/capture-pty-to-journal.sh      | 21 +++++++++++++++++++
 .../system/activation/switchable-system.nix   |  8 +++++++
 .../linux/nixos-rebuild/nixos-rebuild.sh      |  3 +++
 4 files changed, 35 insertions(+)
 create mode 100755 nixos/modules/system/activation/capture-pty-to-journal.sh

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 06c3e1949b70..c86b51dd107f 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -24,6 +24,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 - A new option `system.etc.overlay.enable` was added. If enabled, `/etc` is
   mounted via an overlayfs instead of being created by a custom perl script.
 
+- `nixos-rebuild` output is now logged to the journal of the target system,
+  allowing finding what was done even if the session crashed.
+
 - It is now possible to have a completely perlless system (i.e. a system
   without perl). Previously, the NixOS activation depended on two perl scripts
   which can now be replaced via an opt-in mechanism. To make your system
diff --git a/nixos/modules/system/activation/capture-pty-to-journal.sh b/nixos/modules/system/activation/capture-pty-to-journal.sh
new file mode 100755
index 000000000000..05577887e419
--- /dev/null
+++ b/nixos/modules/system/activation/capture-pty-to-journal.sh
@@ -0,0 +1,21 @@
+#! @runtimeShell@
+# shellcheck shell=bash
+
+if [ -x "@runtimeShell@" ]; then export SHELL="@runtimeShell@"; fi;
+
+# Runs the provided command in script(1) with logging of stdout to the systemd journal.
+# This is necessary to keep the command thinking it is operating against a
+# terminal while still logging the output regardless. This is split into a
+# helper script to cleanly deal with shell quoting.
+#
+# This has been checked by some manual testing that this works fine even if the
+# journal has exploded or does not exist, such as in a container, chroot or
+# such cases.
+
+LABEL=${LABEL:-nixos-rebuild}
+# the cat >/dev/null is load bearing if systemd-cat fails to initialize,
+# because script does not like having its output fd hang up on it, and seems to
+# hang the terminal if that happens.
+#
+# ${*@Q} - the * array (all args as one word), with shell quoting applied (@Q modifier)
+@script@ --quiet --flush --log-out >(systemd-cat -t "$LABEL" >/dev/null 2>&1 || cat >/dev/null) --command "${*@Q}"
diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index 00bc18e48d1f..f527a1b5c97b 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -42,6 +42,14 @@ in
         ;
 
       chmod +x $out/bin/switch-to-configuration
+
+      substitute ${./capture-pty-to-journal.sh} $out/bin/capture-pty-to-journal \
+        --subst-var-by runtimeShell "${pkgs.bash}/bin/sh" \
+        --subst-var-by script "${pkgs.util-linux}/bin/script" \
+        ;
+
+      chmod +x $out/bin/capture-pty-to-journal
+
       ${lib.optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''
         if ! output=$(${perlWrapped}/bin/perl -c $out/bin/switch-to-configuration 2>&1); then
           echo "switch-to-configuration syntax is not valid:"
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 2051368a49f6..b3b30954ef2e 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -765,6 +765,9 @@ if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" =
         "--service-type=exec"
         "--unit=nixos-rebuild-switch-to-configuration"
         "--wait"
+        # Grabs the output of switching configurations and sends it to the
+        # journal without disturbing the terminal attachment
+        "$pathToConfig/bin/capture-pty-to-journal"
     )
     # Check if we have a working systemd-run. In chroot environments we may have
     # a non-working systemd, so we fallback to not using systemd-run.
