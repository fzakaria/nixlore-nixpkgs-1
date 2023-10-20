From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: Reword the system switch chapter
Date: Fri, 20 Oct 2023 13:29:32 +0000
Message-ID: <262300.patch.20d2eee89c78@nixpkgs.nixlore.dev>
In-Reply-To: <262300@nixpkgs.nixlore.dev>
References: <262300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262300/commits/20d2eee89c78dbde09f338921c2d0477fa1744c0
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much nicer english. No actual contents were changed.
---
 .../development/activation-script.section.md  | 48 +++++++--------
 .../development/unit-handling.section.md      | 60 +++++++++----------
 ...-happens-during-a-system-switch.chapter.md | 48 +++++++--------
 3 files changed, 78 insertions(+), 78 deletions(-)

diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
index cc317a6a01aa..b0a881ff2543 100644
--- a/nixos/doc/manual/development/activation-script.section.md
+++ b/nixos/doc/manual/development/activation-script.section.md
@@ -1,19 +1,19 @@
 # Activation script {#sec-activation-script}
 
-The activation script is a bash script called to activate the new
-configuration which resides in a NixOS system in `$out/activate`. Since its
-contents depend on your system configuration, the contents may differ.
+The activation script is a bash script that can be found in `$out/activate` on a
+NixOS system and that is called to activate the new configuration. Since its
+content depends on the configuration of the system, the contents may vary.
 This chapter explains how the script works in general and some common NixOS
-snippets. Please be aware that the script is executed on every boot and system
-switch, so tasks that can be performed in other places should be performed
-there (for example letting a directory of a service be created by systemd using
+snippets. Please note that the script will be executed on every boot and system
+switch, so tasks that can be done in other places should be done
+there (e.g. have a directory of a service be created by systemd using
 mechanisms like `StateDirectory`, `CacheDirectory`, ... or if that's not
-possible using `preStart` of the service).
+possible, use `preStart` of the service).
 
 Activation scripts are defined as snippets using
-[](#opt-system.activationScripts). They can either be a simple multiline string
-or an attribute set that can depend on other snippets. The builder for the
-activation script will take these dependencies into account and order the
+[](#opt-system.activationScripts). They can be either a simple multi-line string,
+or an attribute set that can depend on other snippets. The activation script
+builder will take these dependencies into account and arranges the
 snippets accordingly. As a simple example:
 
 ```nix
@@ -26,35 +26,35 @@ system.activationScripts.my-activation-script = {
 };
 ```
 
-This example creates an activation script snippet that is run after the `etc`
-snippet. The special variable `supportsDryActivation` can be set so the snippet
-is also run when `nixos-rebuild dry-activate` is run. To differentiate between
+This example creates an activation script snippet to run after the `etc`
+snippet. The special variable `supportsDryActivation` can be set so that the
+snippet is also run when `nixos-rebuild dry-activate` is run. To distinguish between
 real and dry activation, the `$NIXOS_ACTION` environment variable can be
-read which is set to `dry-activate` when a dry activation is done.
+read which is set to `dry-activate` when a dry activation is performed.
 
 An activation script can write to special files instructing
 `switch-to-configuration` to restart/reload units. The script will take these
 requests into account and will incorporate the unit configuration as described
 above. This means that the activation script will "fake" a modified unit file
-and `switch-to-configuration` will act accordingly. By doing so, configuration
-like [systemd.services.\<name\>.restartIfChanged](#opt-systemd.services) is
-respected. Since the activation script is run **after** services are already
+and `switch-to-configuration` will act accordingly. This will respect configurations
+such as [systemd.services.\<name\>.restartIfChanged](#opt-systemd.services).
+As the activation script is run **after** services have already been
 stopped, [systemd.services.\<name\>.stopIfChanged](#opt-systemd.services)
-cannot be taken into account anymore and the unit is always restarted instead
-of being stopped and started afterwards.
+can no longer be taken into account, and the unit will always be restarted, rather
+than stopped and then started again.
 
 The files that can be written to are `/run/nixos/activation-restart-list` and
 `/run/nixos/activation-reload-list` with their respective counterparts for
 dry activation being `/run/nixos/dry-activation-restart-list` and
 `/run/nixos/dry-activation-reload-list`. Those files can contain
-newline-separated lists of unit names where duplicates are being ignored. These
-files are not create automatically and activation scripts must take the
-possibility into account that they have to create them first.
+newline-separated lists of unit names with duplicates being ignored. These
+files are not created automatically, so activation scripts must be aware
+that they may need to be created first.
 
 ## NixOS snippets {#sec-activation-script-nixos-snippets}
 
-There are some snippets NixOS enables by default because disabling them would
-most likely break your system. This section lists a few of them and what they
+There are some snippets that NixOS enables by default because disabling them would
+most likely break your system. This section lists some of them and what they
 do:
 
 - `binsh` creates `/bin/sh` which points to the runtime shell
diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
index 32d44dbfff05..959e42d7e3b7 100644
--- a/nixos/doc/manual/development/unit-handling.section.md
+++ b/nixos/doc/manual/development/unit-handling.section.md
@@ -1,65 +1,65 @@
 # Unit handling {#sec-unit-handling}
 
-To figure out what units need to be started/stopped/restarted/reloaded, the
-script first checks the current state of the system, similar to what `systemctl
-list-units` shows. For each of the units, the script goes through the following
+To find out which units to start/stop/restart/reload, the script first checks
+the current state of the system, similar to what `systemctl
+list-units` shows. For each of the units, the script performs the following
 checks:
 
-- Is the unit file still in the new system? If not, **stop** the service unless
-  it sets `X-StopOnRemoval` in the `[Unit]` section to `false`.
+- Does the unit file still exist in the new system? If not, **stop** the service
+  unless it sets `X-StopOnRemoval` in the `[Unit]` section to `false`.
 
-- Is it a `.target` unit? If so, **start** it unless it sets
-  `RefuseManualStart` in the `[Unit]` section to `true` or `X-OnlyManualStart`
+- Is it a `.target` unit? If so, **start** it, unless it sets
+  `RefuseManualStart` in the `[Unit]` section to `true`, or `X-OnlyManualStart`
   in the `[Unit]` section to `true`. Also **stop** the unit again unless it
   sets `X-StopOnReconfiguration` to `false`.
 
 - Are the contents of the unit files different? They are compared by parsing
-  them and comparing their contents. If they are different but only
+  them and comparing their contents. If they are different, but only
   `X-Reload-Triggers` in the `[Unit]` section is changed, **reload** the unit.
   The NixOS module system allows setting these triggers with the option
   [systemd.services.\<name\>.reloadTriggers](#opt-systemd.services). There are
-  some additional keys in the `[Unit]` section that are ignored as well. If the
-  unit files differ in any way, the following actions are performed:
+  some additional keys in the `[Unit]` section which are also ignored. If the
+  unit files differ in any way, the following actions are taken:
 
-  - `.path` and `.slice` units are ignored. There is no need to restart them
-    since changes in their values are applied by systemd when systemd is
+  - `.path` and `.slice` units will be ignored. There is no need to restart them,
+    as changes to their values will be applied by systemd when systemd is
     reloaded.
 
-  - `.mount` units are **reload**ed if only their `Options` changed. If anything
-    else changed (like `What`), they are **restart**ed unless they are the mount
-    unit for `/` or `/nix` in which case they are reloaded to prevent the system
+  - `.mount` units will be **reload**ed if only their `Options` changed. If anything
+    else changed (like `What`), they will be **restart**ed unless they are the mount
+    unit for `/` or `/nix` in which case they will be reloaded to prevent the system
     from crashing. Note that this is the case for `.mount` units and not for
     mounts from `/etc/fstab`. These are explained in [](#sec-switching-systems).
 
-  - `.socket` units are currently ignored. This is to be fixed at a later
+  - `.socket` units will currently be ignored. This wilwill fixed at a later
     point.
 
-  - The rest of the units (mostly `.service` units) are then **reload**ed if
+  - The remaining units (mostly `.service` units) will then be **reload**ed if
     `X-ReloadIfChanged` in the `[Service]` section is set to `true` (exposed
     via [systemd.services.\<name\>.reloadIfChanged](#opt-systemd.services)).
-    A little exception is done for units that were deactivated in the meantime,
-    for example because they require a unit that got stopped before. These
-    are **start**ed instead of reloaded.
+    A small exception is made for units that have been deactivated in the meantime,
+    for example because they require a unit that was previously stopped. These
+    will be **start**ed instead of reloaded.
 
-  - If the reload flag is not set, some more flags decide if the unit is
+  - If the reload flag is not set, a few flags decide whether the unit will be
     skipped. These flags are `X-RestartIfChanged` in the `[Service]` section
     (exposed via
     [systemd.services.\<name\>.restartIfChanged](#opt-systemd.services)),
     `RefuseManualStop` in the `[Unit]` section, and `X-OnlyManualStart` in the
     `[Unit]` section.
 
-  - Further behavior depends on the unit having `X-StopIfChanged` in the
+  - Further behaviour depends on the unit having `X-StopIfChanged` in the
     `[Service]` section set to `true` (exposed via
     [systemd.services.\<name\>.stopIfChanged](#opt-systemd.services)). This is
-    set to `true` by default and must be explicitly turned off if not wanted.
-    If the flag is enabled, the unit is **stop**ped and then **start**ed. If
-    not, the unit is **restart**ed. The goal of the flag is to make sure that
-    the new unit never runs in the old environment which is still in place
-    before the activation script is run. This behavior is different when the
-    service is socket-activated, as outlined in the following steps.
+    set to `true` by default, and must be explicitly disabled if not desired.
+    If the flag is enabled, the unit will be **stop**ped and then **start**ed. If
+    not, the unit will be **restart**ed. The purpose of the flag is to ensure that
+    the new unit is never run in the old environment, which is still in place
+    before the activation script is run. This behaviour is different if the
+    service is socket-activated, as described in the following step.
 
   - The last thing that is taken into account is whether the unit is a service
     and socket-activated. If `X-StopIfChanged` is **not** set, the service
-    is **restart**ed with the others. If it is set, both the service and the
-    socket are **stop**ped and the socket is **start**ed, leaving socket
+    will be **restart**ed with the others. If it is set, both the service and the
+    socket will be **stop**ped, and the socket will be **start**ed, leaving socket
     activation to start the service when it's needed.
diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
index 5d6d67f1aa92..da6eec906567 100644
--- a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
+++ b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
@@ -1,50 +1,50 @@
 # What happens during a system switch? {#sec-switching-systems}
 
-Running `nixos-rebuild switch` is one of the more common tasks under NixOS.
-This chapter explains some of the internals of this command to make it simpler
-for new module developers to configure their units correctly and to make it
-easier to understand what is happening and why for curious administrators.
+Running `nixos-rebuild switch` is one of the more common tasks in NixOS.
+This chapter explains some of the internals of this command to make it easier
+for new module developers to configure their units correctly, and to make it
+easier for curious administrators to understand what is happening and why.
 
 `nixos-rebuild`, like many deployment solutions, calls `switch-to-configuration`
-which resides in a NixOS system at `$out/bin/switch-to-configuration`. The
-script is called with the action that is to be performed like `switch`, `test`,
-`boot`. There is also the `dry-activate` action which does not really perform
-the actions but rather prints what it would do if you called it with `test`.
-This feature can be used to check what service states would be changed if the
-configuration was switched to.
+which is located at `$out/bin/switch-to-configuration` in a NixOS system. The
+script is called with the action that is to be performed, such as `switch`, `test`,
+`boot`. There is also the `dry-activate` action which does not actually perform
+the actions but rather prints out what it would do if you called it with `test`.
+This feature can be used to check chich service states would be changed if the
+configuration were switched to.
 
-If the action is `switch` or `boot`, the bootloader is updated first so the
+If the action is `switch` or `boot`, the boot loader will be updated first, so the
 configuration will be the next one to boot. Unless `NIXOS_NO_SYNC` is set to
-`1`, `/nix/store` is synced to disk.
+`1`, `/nix/store` will be synced to disk.
 
 If the action is `switch` or `test`, the currently running system is inspected
 and the actions to switch to the new system are calculated. This process takes
-two data sources into account: `/etc/fstab` and the current systemd status.
+into account two sources of data: `/etc/fstab` and the current systemd status.
 Mounts and swaps are read from `/etc/fstab` and the corresponding actions are
-generated. If the options of a mount are modified, for example, the proper `.mount`
+generated. For example, if the options of a mount are modified, the proper `.mount`
 unit is reloaded (or restarted if anything else changed and it's neither the root
 mount or the nix store). The current systemd state is inspected, the difference
 between the current system and the desired configuration is calculated and
-actions are generated to get to this state. There are a lot of nuances that can
+actions are generated to get to that state. There are many nuances that can
 be controlled by the units which are explained here.
 
-After calculating what should be done, the actions are carried out. The order
+After calculating what needs to be done, the actions are executed. The order
 of actions is always the same:
 - Stop units (`systemctl stop`)
-- Run activation script (`$out/activate`)
-- See if the activation script requested more units to restart
-- Restart systemd if needed (`systemd daemon-reexec`)
-- Forget about the failed state of units (`systemctl reset-failed`)
+- Run the activation script (`$out/activate`)
+- See if the activation script has requested more units to restart
+- Restart systemd if necessary (`systemd daemon-reexec`)
+- Forget about the failed state of all units (`systemctl reset-failed`)
 - Reload systemd (`systemctl daemon-reload`)
-- Reload systemd user instances (`systemctl --user daemon-reload`)
+- Reload user instances of systemd (`systemctl --user daemon-reload`)
 - Set up tmpfiles (`systemd-tmpfiles --create`)
 - Reload units (`systemctl reload`)
 - Restart units (`systemctl restart`)
 - Start units (`systemctl start`)
-- Inspect what changed during these actions and print units that failed and
-  that were newly started
+- Check what has changed during these actions, and print out the units that failed
+- and that were newly started
 
-Most of these actions are either self-explaining but some of them have to do
+Most of these actions are either self-explanatory, but some of them have to do
 with our units or the activation script. For this reason, these topics are
 explained in the next sections.
 
