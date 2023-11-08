From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PoC: NixOS `apply` script refactor
Date: Wed, 08 Nov 2023 16:23:55 +0000
Message-ID: <266293.patch.70104bba05d8@nixpkgs.nixlore.dev>
In-Reply-To: <266293@nixpkgs.nixlore.dev>
References: <266293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266293/commits/70104bba05d8e778488d2b1e851527a46cdcf040
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This explores part of what's proposed in

https://github.com/NixOS/nixpkgs/issues/266290

Refer to that issue for design and discussion.
---
 nixos/modules/system/apply/nixos-apply.sh     | 97 +++++++++++++++++++
 .../linux/nixos-rebuild/default.nix           |  1 +
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 67 ++-----------
 3 files changed, 107 insertions(+), 58 deletions(-)
 create mode 100644 nixos/modules/system/apply/nixos-apply.sh

diff --git a/nixos/modules/system/apply/nixos-apply.sh b/nixos/modules/system/apply/nixos-apply.sh
new file mode 100644
index 000000000000..d70fc9308ccb
--- /dev/null
+++ b/nixos/modules/system/apply/nixos-apply.sh
@@ -0,0 +1,97 @@
+# This shell library is used by both
+#   - The nixos-rebuild package: for applying configurations that pre-date the toplevel/bin/apply script
+#   - toplevel/bin/apply: the normal script for applying configurations
+#   - system.build.apply: same script but not incorporated into toplevel (it's a tradeoff)
+#
+# Relevant tests:
+#   - nixos-rebuild.tests
+#   - TBD
+
+# TODO: Test deploying a legacy config in a NixOS test. Remove `bin/apply` using override? Or add an internal option to avoid adding `apply`?
+# TODO: Move the documentation to the manual
+# TODO: Is it ok for action=test not to produce a result symlink? It's undocumented and might have been a mistake that's been cautiously preserved.
+#       I would consider it to be a bug. A surprise result symlink will be a GC root that the user is unaware of, taking up space.
+# TODO: Canonicalize pathToConfig with readlink for consistency? Currently rollbacks make them point to the profile symlink instead.
+# TODO: Test --target-host
+
+# Run $action
+#
+# Prerequisites:
+#  - $action: The switch-to-configuration subcommand (ie boot|switch|boot|dry-activate)
+#  - $pathToConfig: The toplevel, or the special string "rollback"
+#  - $profile: The profile location
+#  - targetHostCmd: A function that runs a command on the target host. This is
+#    an artefact of legacy configuration support, where we can't just invoke bin/apply
+#    New deployment methods should just ssh once and invoke bin/apply directly.
+#      - e.g. for local execution: targetHostCmd(){ "$@"; }
+#      - see nixos-rebuild
+nixos_apply_run_action() {
+
+    if [[ "$pathToConfig" == rollback ]]; then
+        if [[ "$action" == switch || "$action" == test ]]; then
+            targetHostCmd nix-env -p "$profile" --rollback
+            pathToConfig="$profile"
+        else
+            systemNumber=$(
+                targetHostCmd nix-env -p "$profile" --list-generations |
+                sed -n '/current/ {g; p;}; s/ *\([0-9]*\).*/\1/; h'
+            )
+            pathToConfig="$profile"-${systemNumber}-link
+        fi
+
+    else # [[ -n "$rollback" ]]
+        targetHostCmd nix-env -p "$profile" --set "$pathToConfig"
+    fi
+
+    # Using systemd-run here to protect against PTY failures/network
+    # disconnections during rebuild.
+    # See: https://github.com/NixOS/nixpkgs/issues/39118
+    cmd=(
+        "systemd-run"
+        "-E" "LOCALE_ARCHIVE" # Will be set to new value early in switch-to-configuration script, but interpreter starts out with old value
+        "-E" "NIXOS_INSTALL_BOOTLOADER"
+        "--collect"
+        "--no-ask-password"
+        "--pty"
+        "--quiet"
+        "--same-dir"
+        "--service-type=exec"
+        "--unit=nixos-rebuild-switch-to-configuration"
+        "--wait"
+    )
+    # Check if we have a working systemd-run. In chroot environments we may have
+    # a non-working systemd, so we fallback to not using systemd-run.
+    # You may also want to explicitly set NIXOS_SWITCH_USE_DIRTY_ENV environment
+    # variable, since systemd-run runs inside an isolated environment and
+    # this may break some post-switch scripts. However keep in mind that this
+    # may be dangerous in remote access (e.g. SSH).
+    if [[ -n "$NIXOS_SWITCH_USE_DIRTY_ENV" ]]; then
+        log "warning: skipping systemd-run since NIXOS_SWITCH_USE_DIRTY_ENV is set. This environment variable will be ignored in the future"
+        cmd=()
+    elif ! targetHostCmd "${cmd[@]}" true &>/dev/null; then
+        logVerbose "Skipping systemd-run to switch configuration since it is not working in target host."
+        cmd=(
+            "env"
+            "-i"
+            "LOCALE_ARCHIVE=$LOCALE_ARCHIVE"
+            "NIXOS_INSTALL_BOOTLOADER=$NIXOS_INSTALL_BOOTLOADER"
+        )
+    else
+        logVerbose "Using systemd-run to switch configuration."
+    fi
+    if [[ -z "$specialisation" ]]; then
+        cmd+=("$pathToConfig/bin/switch-to-configuration")
+    else
+        cmd+=("$pathToConfig/specialisation/$specialisation/bin/switch-to-configuration")
+
+        if [[ ! -f "${cmd[-1]}" ]]; then
+            log "error: specialisation not found: $specialisation"
+            exit 1
+        fi
+    fi
+
+    if ! targetHostCmd "${cmd[@]}" "$action"; then
+        log "warning: error(s) occurred while switching to the new configuration"
+        exit 1
+    fi
+}
\ No newline at end of file
diff --git a/pkgs/os-specific/linux/nixos-rebuild/default.nix b/pkgs/os-specific/linux/nixos-rebuild/default.nix
index 6c150b1b8cdb..8ce7eea5ffbb 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/default.nix
+++ b/pkgs/os-specific/linux/nixos-rebuild/default.nix
@@ -16,6 +16,7 @@ in
 substituteAll {
   name = "nixos-rebuild";
   src = ./nixos-rebuild.sh;
+  nixos_apply_sh = ./../../../../nixos/modules/system/apply/nixos-apply.sh;
   dir = "bin";
   isExecutable = true;
   inherit runtimeShell nix;
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index dddae8da2068..37fafb4945bd 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -9,6 +9,8 @@ shopt -s inherit_errexit
 
 export PATH=@path@:$PATH
 
+source @nixos_apply_sh@
+
 showSyntax() {
     exec man nixos-rebuild
     exit 1
@@ -598,15 +600,14 @@ fi
 # current directory (for "build" and "test").
 if [ -z "$rollback" ]; then
     log "building the system configuration..."
-    if [[ "$action" = switch || "$action" = boot ]]; then
+    if [[ "$action" = test || "$action" = switch || "$action" = boot ]]; then
         if [[ -z $flake ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
         else
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
         copyToTarget "$pathToConfig"
-        targetHostCmd nix-env -p "$profile" --set "$pathToConfig"
-    elif [[ "$action" = test || "$action" = build || "$action" = dry-build || "$action" = dry-activate ]]; then
+    elif [[ "$action" = build || "$action" = dry-build || "$action" = dry-activate ]]; then
         if [[ -z $flake ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A system -k "${extraBuildFlags[@]}")"
         else
@@ -632,10 +633,10 @@ if [ -z "$rollback" ]; then
         copyToTarget "$pathToConfig"
     fi
 else # [ -n "$rollback" ]
-    if [[ "$action" = switch || "$action" = boot ]]; then
-        targetHostCmd nix-env --rollback -p "$profile"
-        pathToConfig="$profile"
-    elif [[ "$action" = test || "$action" = build ]]; then
+    if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" = dry-activate ]]; then
+        # Handled by nixos_apply_run_action
+        :
+    elif [[ "$action" = build ]]; then
         systemNumber=$(
             targetHostCmd nix-env -p "$profile" --list-generations |
             sed -n '/current/ {g; p;}; s/ *\([0-9]*\).*/\1/; h'
@@ -653,57 +654,7 @@ fi
 # If we're not just building, then make the new configuration the boot
 # default and/or activate it now.
 if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" = dry-activate ]]; then
-    # Using systemd-run here to protect against PTY failures/network
-    # disconnections during rebuild.
-    # See: https://github.com/NixOS/nixpkgs/issues/39118
-    cmd=(
-        "systemd-run"
-        "-E" "LOCALE_ARCHIVE" # Will be set to new value early in switch-to-configuration script, but interpreter starts out with old value
-        "-E" "NIXOS_INSTALL_BOOTLOADER"
-        "--collect"
-        "--no-ask-password"
-        "--pty"
-        "--quiet"
-        "--same-dir"
-        "--service-type=exec"
-        "--unit=nixos-rebuild-switch-to-configuration"
-        "--wait"
-    )
-    # Check if we have a working systemd-run. In chroot environments we may have
-    # a non-working systemd, so we fallback to not using systemd-run.
-    # You may also want to explicitly set NIXOS_SWITCH_USE_DIRTY_ENV environment
-    # variable, since systemd-run runs inside an isolated environment and
-    # this may break some post-switch scripts. However keep in mind that this
-    # may be dangerous in remote access (e.g. SSH).
-    if [[ -n "$NIXOS_SWITCH_USE_DIRTY_ENV" ]]; then
-        log "warning: skipping systemd-run since NIXOS_SWITCH_USE_DIRTY_ENV is set. This environment variable will be ignored in the future"
-        cmd=()
-    elif ! targetHostCmd "${cmd[@]}" true &>/dev/null; then
-        logVerbose "Skipping systemd-run to switch configuration since it is not working in target host."
-        cmd=(
-            "env"
-            "-i"
-            "LOCALE_ARCHIVE=$LOCALE_ARCHIVE"
-            "NIXOS_INSTALL_BOOTLOADER=$NIXOS_INSTALL_BOOTLOADER"
-        )
-    else
-        logVerbose "Using systemd-run to switch configuration."
-    fi
-    if [[ -z "$specialisation" ]]; then
-        cmd+=("$pathToConfig/bin/switch-to-configuration")
-    else
-        cmd+=("$pathToConfig/specialisation/$specialisation/bin/switch-to-configuration")
-
-        if [[ ! -f "${cmd[-1]}" ]]; then
-            log "error: specialisation not found: $specialisation"
-            exit 1
-        fi
-    fi
-
-    if ! targetHostCmd "${cmd[@]}" "$action"; then
-        log "warning: error(s) occurred while switching to the new configuration"
-        exit 1
-    fi
+    nixos_apply_run_action
 fi
 
 
