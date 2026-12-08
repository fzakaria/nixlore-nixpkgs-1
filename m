From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: add live-switch automatic rollback
Date: Tue, 08 Dec 2026 20:18:54 +0000
Message-ID: <599560.patch.2f331058f3dc@nixpkgs.nixlore.dev>
In-Reply-To: <599560@nixpkgs.nixlore.dev>
References: <599560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599560/commits/2f331058f3dc4cb7028f13ea1cf053ffbacae3dc
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add system.autoUpgrade.rollback.{enable,timeout,healthCheck}. When enabled (switch only), the upgrade service builds without touching the system profile or bootloader, arms a transient systemd-run guard timer, activates with switch-to-configuration test, and runs the optional healthCheck. On failure it reverts to the previous generation; on timeout it quiesces the upgrade service (freezing its main process, terminating its cgroup peers, waiting for the switch-to-configuration lock) before reverting, with the armed timer as fallback if immediate recovery hangs. Commit failures compensate live/profile/boot state, and the no-op path repairs an inconsistent system profile instead of falsely succeeding. Build logs stream to the journal, with the built closure read from the ./result symlink. The allowReboot kernel check, reboot-window gate and reboot are shared with the non-rollback path; kernel/initrd changes commit the boot profile and reboot without the live health check (documented on rollback.enable).

Add the auto-upgrade-rollback VM test covering failing, hung and passing health checks, hung activation, failed timer rollback, boot/profile commit failures, inconsistent-profile repair, and no-op.
---
 nixos/modules/tasks/auto-upgrade.nix  | 368 ++++++++++++++++++++++++--
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/auto-upgrade-rollback.nix | 249 +++++++++++++++++
 3 files changed, 592 insertions(+), 26 deletions(-)
 create mode 100644 nixos/tests/auto-upgrade-rollback.nix

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a60fa6732406..b16d8387231c 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -203,6 +203,60 @@ in
         '';
       };
 
+      rollback = lib.mkOption {
+        default = { };
+        description = ''
+          Configuration for automatic rollback of failed upgrades.
+        '';
+        type = lib.types.submodule {
+          options = {
+            enable = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to enable automatic rollback of failed live upgrades.
+
+                When {option}`system.autoUpgrade.allowReboot` is enabled and a
+                kernel, initrd or kernel-modules change requires a reboot, the
+                upgrade commits the boot profile and reboots without running
+                the live-switch {option}`system.autoUpgrade.rollback.healthCheck`
+                or live-switch rollback.
+              '';
+            };
+
+            timeout = lib.mkOption {
+              type = lib.types.str;
+              default = "60s";
+              example = "5min";
+              description = ''
+                Time span to wait for live-switch activation and
+                {option}`system.autoUpgrade.rollback.healthCheck` to succeed
+                before automatically rolling back to the previous generation.
+
+                This value must be a time span in the format specified by
+                {manpage}`systemd.time(7)`.
+              '';
+            };
+
+            healthCheck = lib.mkOption {
+              type = lib.types.nullOr lib.types.lines;
+              default = null;
+              example = ''
+                systemctl is-system-running --wait
+                curl -fsS http://127.0.0.1:8080/healthz
+              '';
+              description = ''
+                Shell script run after activating the new generation to verify
+                system health before committing it to the system profile and
+                bootloader. Must exit with status 0 before
+                {option}`system.autoUpgrade.rollback.timeout` elapses,
+                otherwise the upgrade is rolled back to the previous generation.
+              '';
+            };
+          };
+        };
+      };
+
     };
 
   };
@@ -222,6 +276,12 @@ in
           The option 'system.autoUpgrade.runGarbageCollection = true' requires 'nix.enable = true'.
         '';
       }
+      {
+        assertion = (cfg.rollback.enable -> cfg.operation == "switch");
+        message = ''
+          The option 'system.autoUpgrade.rollback.enable = true' requires 'system.autoUpgrade.operation = "switch"'.
+        '';
+      }
     ];
 
     system.autoUpgrade.flags = (
@@ -271,48 +331,304 @@ in
         let
           nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
           date = "${pkgs.coreutils}/bin/date";
+          mktemp = "${pkgs.coreutils}/bin/mktemp";
           readlink = "${pkgs.coreutils}/bin/readlink";
+          rm = "${pkgs.coreutils}/bin/rm";
+          sleep = "${pkgs.coreutils}/bin/sleep";
+          nix-env = "${config.nix.package.out}/bin/nix-env";
           shutdown = "${config.systemd.package}/bin/shutdown";
+          systemctl = "${config.systemd.package}/bin/systemctl";
+          systemd-run = "${config.systemd.package}/bin/systemd-run";
+          ln = "${pkgs.coreutils}/bin/ln";
+          flock = "${pkgs.util-linux}/bin/flock";
           upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
+
+          rebootWindowCheck = lib.optionalString (cfg.rebootWindow != null) ''
+            current_time="$(${date} +%H:%M)"
+
+            lower="${cfg.rebootWindow.lower}"
+            upper="${cfg.rebootWindow.upper}"
+
+            if [[ "''${lower}" < "''${upper}" ]]; then
+              if [[ "''${current_time}" > "''${lower}" ]] && \
+                 [[ "''${current_time}" < "''${upper}" ]]; then
+                do_reboot="true"
+              else
+                do_reboot="false"
+              fi
+            else
+              # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
+              # we want to reboot if cur > 23h or cur < 6h
+              if [[ "''${current_time}" < "''${upper}" ]] || \
+                 [[ "''${current_time}" > "''${lower}" ]]; then
+                do_reboot="true"
+              else
+                do_reboot="false"
+              fi
+            fi
+          '';
+
+          # Kernel triple of the booted system, for allowReboot comparison.
+          bootedKernelTriple = ''
+            booted_kernel="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
+          '';
+
+          # Reboot-window gate shared by both allowReboot paths: sets
+          # do_reboot via rebootWindowCheck and exits 0 (skipping the
+          # upgrade) when outside the configured window. Callers follow
+          # with the reboot itself once the gate passes.
+          rebootGate = ''
+            ${rebootWindowCheck}
+            ${lib.optionalString (cfg.rebootWindow != null) ''
+              if [ "''${do_reboot}" != true ]; then
+                echo "Outside of configured reboot window, skipping."
+                exit 0
+              fi
+            ''}
+          '';
+
+          healthCheckScript = pkgs.writeShellScript "nixos-upgrade-health-check" ''
+            set -e
+            export PATH="$PATH:/run/current-system/sw/bin"
+            ${cfg.rollback.healthCheck}
+          '';
+
+          rollbackHelper = pkgs.writeShellScript "nixos-upgrade-rollback" ''
+            set -e
+            prev="$1"
+            state_file="$2"
+            tmpdir="$3"
+            lock_file="/run/nixos/switch-to-configuration.lock"
+
+            wait_for_activation_lock() {
+              attempts=0
+              while [ "$attempts" -lt 100 ]; do
+                if ${flock} -n "$lock_file" -c true 2>/dev/null; then
+                  return 0
+                fi
+                attempts=$((attempts + 1))
+                ${sleep} 0.1
+              done
+              return 1
+            }
+
+            # Symlink creation publishes the entire decision atomically.
+            if ! ${ln} -sT rollback "$state_file" 2>/dev/null; then
+              [ "$(${readlink} "$state_file")" = rollback ] || exit 0
+            fi
+            echo "NixOS upgrade rollback timer triggered; reverting to $prev" >&2
+            upgrade_main_pid="$4"
+
+            # Signal every process in the upgrade service's cgroup except its
+            # main process. The main script is frozen with SIGSTOP first, so
+            # it cannot make progress (or contend for the activation lock)
+            # while a hung activation is terminated and rolled back. It is
+            # terminated only after the rollback has completed, so the
+            # upgrade job does not report completion before recovery.
+            signal_upgrade_peers() {
+              signal_name="$1"
+              cgroup_path="$(${systemctl} show -p ControlGroup --value nixos-upgrade.service 2>/dev/null || true)"
+              procs_file="/sys/fs/cgroup''${cgroup_path}/cgroup.procs"
+              if [ -z "$cgroup_path" ] || [ ! -f "$procs_file" ]; then
+                return 1
+              fi
+              while IFS= read -r pid; do
+                [ -n "$pid" ] || continue
+                [ "$pid" = "$upgrade_main_pid" ] && continue
+                kill -s "$signal_name" "$pid" 2>/dev/null || true
+              done < "$procs_file"
+            }
+
+            finish_upgrade_service() {
+              if [ -n "$upgrade_main_pid" ]; then
+                kill -KILL "$upgrade_main_pid" 2>/dev/null || true
+              fi
+              ${rm} -rf "$tmpdir"
+            }
+
+            # Even a failed rollback must release the stopped oneshot.
+            if [ "$(${systemctl} show -p MainPID --value nixos-upgrade.service || true)" != "$upgrade_main_pid" ]; then
+              upgrade_main_pid=""
+            fi
+            trap finish_upgrade_service EXIT
+            if [ -n "$upgrade_main_pid" ] && kill -STOP "$upgrade_main_pid" 2>/dev/null; then
+              signal_upgrade_peers TERM || true
+              # A child ignoring TERM can outlive the process holding the lock.
+              ${sleep} 0.2
+              signal_upgrade_peers KILL || ${systemctl} kill -s SIGKILL nixos-upgrade.service || true
+            fi
+            if ! wait_for_activation_lock; then
+              echo "Cannot revert to $prev: activation lock is still held." >&2
+              exit 1
+            fi
+            "$prev/bin/switch-to-configuration" test
+          '';
         in
-        if cfg.allowReboot then
+        if cfg.rollback.enable then
           ''
-            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
-            booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
-            built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
+            prev="$(${readlink} -f /run/current-system)"
+            tmpdir="$(${mktemp} -d /run/nixos-upgrade-rollback.XXXXXX)"
+            state_file="$tmpdir/state"
+            rollback_unit="nixos-upgrade-rollback"
+            trap '${rm} -rf "$tmpdir"' EXIT
+
+            # Stream build output to the journal; nixos-rebuild build
+            # leaves its result as $tmpdir/result.
+            (cd "$tmpdir" && ${nixos-rebuild} build ${toString (cfg.flags ++ upgradeFlag)})
+            if [ ! -L "$tmpdir/result" ]; then
+              echo "nixos-rebuild build did not produce $tmpdir/result" >&2
+              exit 1
+            fi
+            built="$(${readlink} -f "$tmpdir/result")"
 
-            ${lib.optionalString (cfg.rebootWindow != null) ''
-              current_time="$(${date} +%H:%M)"
+            if [ -z "$built" ] || [ ! -x "$built/bin/switch-to-configuration" ]; then
+              echo "Failed to determine built system closure: '$built'" >&2
+              exit 1
+            fi
 
-              lower="${cfg.rebootWindow.lower}"
-              upper="${cfg.rebootWindow.upper}"
+            profile=/nix/var/nix/profiles/system
+            profile_current="$(${readlink} -f "$profile" 2>/dev/null || true)"
 
-              if [[ "''${lower}" < "''${upper}" ]]; then
-                if [[ "''${current_time}" > "''${lower}" ]] && \
-                   [[ "''${current_time}" < "''${upper}" ]]; then
-                  do_reboot="true"
-                else
-                  do_reboot="false"
+            # A staged boot generation can differ from the live one.
+            restore_boot() {
+              [ -x "$profile_current/bin/switch-to-configuration" ] &&
+                ${nix-env} -p "$profile" --set "$profile_current" &&
+                "$profile_current/bin/switch-to-configuration" boot
+            }
+
+            ${lib.optionalString cfg.allowReboot ''
+              ${bootedKernelTriple}
+              built_kernel="$(${readlink} "$built"/{initrd,kernel,kernel-modules})"
+
+              if [ "$booted_kernel" != "$built_kernel" ]; then
+                if ! ${nix-env} -p /nix/var/nix/profiles/system --set "$built"; then
+                  echo "Failed to update system profile to $built" >&2
+                  exit 1
                 fi
-              else
-                # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
-                # we want to reboot if cur > 23h or cur < 6h
-                if [[ "''${current_time}" < "''${upper}" ]] || \
-                   [[ "''${current_time}" > "''${lower}" ]]; then
-                  do_reboot="true"
+                if ! "$built/bin/switch-to-configuration" boot; then
+                  echo "Failed to install bootloader entries for $built" >&2
+                  restore_boot || echo "Failed to restore previous boot configuration" >&2
+                  exit 1
+                fi
+                ${rebootGate}
+                ${shutdown} -r +1
+                exit 0
+              fi
+            ''}
+
+            if [ "$built" = "$prev" ]; then
+              # The live system already is the target. Never report success
+              # while the system profile disagrees with it (e.g. after a
+              # previous commit failed after activation): repair the
+              # profile and bootloader entries, or fail loudly.
+              if [ "$profile_current" != "$built" ]; then
+                echo "Live system is $built but system profile is '$profile_current'; repairing profile and bootloader." >&2
+                if ! ${nix-env} -p /nix/var/nix/profiles/system --set "$built"; then
+                  echo "Failed to repair system profile to $built" >&2
+                  exit 1
+                fi
+                if ! "$built/bin/switch-to-configuration" boot; then
+                  echo "Failed to repair bootloader entries for $built" >&2
+                  restore_boot || echo "Failed to restore previous boot configuration" >&2
+                  exit 1
+                fi
+              fi
+              exit 0
+            fi
+
+            rollback_now() {
+              if ${ln} -sT rollback "$state_file" 2>/dev/null; then
+                # Keep the guard timer armed while attempting recovery: if
+                # this rollback hangs or fails, timer expiry lets the
+                # transient rollback unit take over (quiesce this service,
+                # then revert independently) instead of leaving no fallback.
+                if "$prev/bin/switch-to-configuration" test; then
+                  ${systemctl} stop "''${rollback_unit}.timer" && ${rm} -rf "$tmpdir" || true
                 else
-                  do_reboot="false"
+                  echo "Immediate rollback to $prev failed; waiting for the rollback timer to take over." >&2
+                  while ${systemctl} is-active --quiet "''${rollback_unit}.timer" || \
+                        ${systemctl} is-active --quiet "''${rollback_unit}.service"; do
+                    ${sleep} 0.2
+                  done
+                  if [ "$(${readlink} -f /run/current-system)" != "$prev" ]; then
+                    echo "Rollback timer finished without reverting to $prev; retrying once." >&2
+                    "$prev/bin/switch-to-configuration" test || true
+                  fi
                 fi
+              else
+                while ${systemctl} is-active --quiet "''${rollback_unit}.service"; do
+                  ${sleep} 0.2
+                done
+              fi
+            }
+
+            ${systemctl} stop "''${rollback_unit}.timer" "''${rollback_unit}.service" 2>/dev/null || true
+            ${systemctl} reset-failed "''${rollback_unit}.timer" "''${rollback_unit}.service" 2>/dev/null || true
+
+            # Transient units live in /run/systemd/transient, so switch-to-configuration's
+            # daemon-reload and unit reconciliation never cancel this guard timer.
+            ${systemd-run} \
+              --on-active=${lib.escapeShellArg cfg.rollback.timeout} \
+              --timer-property=AccuracySec=1s \
+              --unit="$rollback_unit" \
+              --collect \
+              --description="Automatic rollback of NixOS upgrade" \
+              -- ${rollbackHelper} "$prev" "$state_file" "$tmpdir" "$$"
+
+            # Once armed, the helper needs the claim directory even if
+            # this script exits unexpectedly.
+            trap - EXIT
+            if ! "$built/bin/switch-to-configuration" test; then
+              echo "Activation of $built failed; rolling back to $prev" >&2
+              rollback_now
+              exit 1
+            fi
+
+            ${lib.optionalString (cfg.rollback.healthCheck != null) ''
+              if ! ${healthCheckScript}; then
+                echo "Health check failed for $built; rolling back to $prev" >&2
+                rollback_now
+                exit 1
               fi
             ''}
 
-            if [ "''${booted}" = "''${built}" ]; then
+            if ${ln} -sT commit "$state_file" 2>/dev/null; then
+              ${systemctl} stop "''${rollback_unit}.timer" 2>/dev/null || true
+              trap '${rm} -rf "$tmpdir"' EXIT
+              commit_failed=""
+              if ! ${nix-env} -p /nix/var/nix/profiles/system --set "$built"; then
+                echo "Failed to update system profile to $built" >&2
+                commit_failed=1
+              elif ! "$built/bin/switch-to-configuration" boot; then
+                echo "Failed to install bootloader entries for $built" >&2
+                commit_failed=1
+              fi
+              if [ -n "$commit_failed" ]; then
+                echo "Commit of $built failed; rolling back to $prev" >&2
+                if ! "$prev/bin/switch-to-configuration" test; then
+                  echo "Warning: live rollback to $prev failed during commit compensation" >&2
+                fi
+                restore_boot || echo "Failed to restore previous boot configuration" >&2
+                exit 1
+              fi
+            else
+              echo "Rollback timer already triggered before upgrade could commit." >&2
+              while ${systemctl} is-active --quiet "''${rollback_unit}.service"; do
+                ${sleep} 0.5
+              done
+              exit 1
+            fi
+          ''
+        else if cfg.allowReboot then
+          ''
+            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
+            ${bootedKernelTriple}
+            built_kernel="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
+
+            if [ "$booted_kernel" = "$built_kernel" ]; then
               ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
-            ${lib.optionalString (cfg.rebootWindow != null) ''
-              elif [ "''${do_reboot}" != true ]; then
-                echo "Outside of configured reboot window, skipping."
-            ''}
             else
+              ${rebootGate}
               ${shutdown} -r +1
             fi
           ''
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..04e5ce08ef8e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -312,6 +312,7 @@ in
   auth-mysql = runTest ./auth-mysql.nix;
   authelia = runTest ./authelia.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
+  auto-upgrade-rollback = runTest ./auto-upgrade-rollback.nix;
   autobrr = runTest ./autobrr.nix;
   autofs = runTest ./autofs.nix;
   autopush-rs = runTest ./autopush-rs.nix;
diff --git a/nixos/tests/auto-upgrade-rollback.nix b/nixos/tests/auto-upgrade-rollback.nix
new file mode 100644
index 000000000000..cfa9a324f9fc
--- /dev/null
+++ b/nixos/tests/auto-upgrade-rollback.nix
@@ -0,0 +1,249 @@
+{ pkgs, ... }:
+{
+  name = "auto-upgrade-rollback";
+
+  nodes.machine =
+    {
+      lib,
+      pkgs,
+      ...
+    }:
+    {
+      nix = {
+        enable = true;
+        settings = {
+          sandbox = false;
+          substituters = lib.mkForce [ ];
+          hashed-mirrors = null;
+          connect-timeout = 1;
+        };
+      };
+
+      system.switch.enable = true;
+
+      system.activationScripts.failRecovery.text = ''
+        if [ -e /run/fail-recovery ]; then
+          echo attempted > /run/recovery-seen
+          false
+        fi
+      '';
+
+      # The direct-boot VM has no BIOS embedding area. Exercise GRUB menu
+      # regeneration without installing boot code on the root filesystem.
+      boot.loader.grub.devices = lib.mkForce [ "nodev" ];
+      boot.loader.grub.extraInstallCommands = ''
+        echo "$1" >> /run/boot-attempts
+        if [ -e /run/fail-boot-once ]; then
+          ${pkgs.coreutils}/bin/rm /run/fail-boot-once
+          exit 1
+        fi
+      '';
+
+      environment.etc."upgrade-generation".text = "v1";
+
+      specialisation.target-v2.configuration = {
+        environment.etc."upgrade-generation".text = lib.mkForce "v2";
+      };
+
+      # Activating this specialisation hangs inside switch-to-configuration
+      # (holding the activation lock), unlike a hung health check which
+      # only hangs after activation has completed and released the lock.
+      specialisation.target-v2-hung.configuration = {
+        environment.etc."upgrade-generation".text = lib.mkForce "v2";
+        system.activationScripts.hungActivation.text = ''
+          trap "" TERM
+          echo "$BASHPID" > /run/hung-pid
+          printf hung > /run/hung-activation-seen
+          ${pkgs.coreutils}/bin/sleep 60
+        '';
+      };
+
+      system.autoUpgrade = {
+        enable = true;
+        upgrade = false;
+        persistent = false;
+        dates = "yearly";
+        flags = [
+          "--file"
+          "/run/upgrade-target.nix"
+        ];
+        rollback = {
+          enable = true;
+          timeout = "5s";
+          healthCheck = ''
+            cat /etc/upgrade-generation > /run/health-check-seen
+            mode="$(cat /run/health-check-mode 2>/dev/null || echo pass)"
+            case "$mode" in
+              pass)
+                test "$(cat /etc/upgrade-generation)" = "v2"
+                ;;
+              fail)
+                exit 1
+                ;;
+              fail-recovery)
+                touch /run/fail-recovery
+                sleep 60
+                ;;
+              hang)
+                sleep 60
+                ;;
+              *)
+                exit 2
+                ;;
+            esac
+          '';
+        };
+      };
+
+      system.extraDependencies = [
+        pkgs.bash
+        pkgs.coreutils
+      ];
+
+      # The upgrade service builds the fixture target with nix-build inside
+      # the VM, so the store must be writable and the VM needs enough memory
+      # for the daemon (mirrors nixos-rebuild-store-path).
+      virtualisation = {
+        cores = 2;
+        memorySize = 4096;
+        writableStore = true;
+      };
+    };
+
+  testScript =
+    let
+      ln = "${pkgs.coreutils}/bin/ln";
+    in
+    ''
+      from datetime import timedelta
+
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+
+      prev = machine.succeed("readlink -f /run/current-system").strip()
+      target = machine.succeed("readlink -f /run/current-system/specialisation/target-v2").strip()
+      hung_target = machine.succeed("readlink -f /run/current-system/specialisation/target-v2-hung").strip()
+      assert prev != target, f"Expected distinct closures, both were {prev}"
+      assert hung_target != prev and hung_target != target, "Expected distinct hung-activation closure"
+
+      # Seed the system profile so we can verify whether upgrades mutate it.
+      machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {prev}")
+
+      # Point nixos-rebuild build at the given closure via a fast local
+      # derivation, and pre-build it so the upgrade service's nix-build is
+      # a lookup of a valid output rather than a fresh in-service build.
+      def write_upgrade_target(closure):
+          machine.succeed(
+              f"""cat > /run/upgrade-target.nix <<'EOF'
+      {{
+        config.system.build.toplevel = derivation {{
+          name = "nixos-system-target-v2";
+          system = builtins.currentSystem;
+          builder = "/bin/sh";
+          args = [ "-c" "${ln} -s {closure} $out" ];
+          target = builtins.storePath "{closure}";
+          ln = builtins.storePath "${ln}";
+        }};
+      }}
+      EOF"""
+          )
+          machine.succeed("nix-build /run/upgrade-target.nix --attr config.system.build.toplevel --no-out-link")
+
+      write_upgrade_target(target)
+
+      with subtest("Failing healthCheck reverts to previous generation"):
+          machine.succeed("rm -f /run/health-check-seen && printf fail > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("Hung healthCheck triggers transient rollback timer"):
+          machine.succeed("rm -f /run/health-check-seen && printf hang > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("Hung activation triggers transient rollback timer"):
+          write_upgrade_target(hung_target)
+          machine.succeed("rm -f /run/health-check-seen /run/hung-activation-seen && printf pass > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/hung-activation-seen").strip() == "hung"
+          machine.fail("test -f /run/health-check-seen")
+          machine.fail("kill -0 $(cat /run/hung-pid)")
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+          write_upgrade_target(target)
+
+      with subtest("Failed timer rollback releases the upgrade job"):
+          machine.succeed("printf fail-recovery > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service", timeout=timedelta(seconds=30))
+          machine.succeed("test -s /run/recovery-seen && rm /run/fail-recovery")
+          machine.succeed("systemctl is-failed nixos-upgrade.service")
+          machine.succeed(f"{prev}/bin/switch-to-configuration test")
+
+      with subtest("Boot failure restores the previous boot entry and live system"):
+          machine.succeed("printf pass > /run/health-check-mode && rm -f /run/boot-attempts && touch /run/fail-boot-once")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/boot-attempts").splitlines() == [target, prev]
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+
+      with subtest("Passing healthCheck commits the new generation"):
+          machine.succeed("rm -f /run/health-check-seen && printf pass > /run/health-check-mode")
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == target
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v2"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == target
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("No-op repairs inconsistent system profile"):
+          machine.succeed("rm -f /run/health-check-seen")
+          machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {prev}")
+          machine.succeed("touch /run/fail-boot-once")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+          machine.succeed("systemctl start nixos-upgrade.service")
+          machine.fail("test -f /run/health-check-seen")
+          assert machine.succeed("readlink -f /run/current-system").strip() == target
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v2"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == target
+
+      with subtest("No-op when already running the target generation"):
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("readlink -f /run/current-system").strip() == target
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == target
+
+      with subtest("Profile commit failure reverts live system and recovers"):
+          machine.succeed(f"{prev}/bin/switch-to-configuration test")
+          machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {prev}")
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          # Break the profile path so the commit-time nix-env update fails
+          # after activation and the health check have succeeded.
+          machine.succeed("rm -rf /nix/var/nix/profiles/system && touch /nix/var/nix/profiles/system")
+          machine.succeed("rm -f /run/health-check-seen && printf pass > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          # Repair the fixture and rerun: the upgrade is redone and commits
+          # instead of a later run falsely no-op succeeding.
+          machine.succeed(f"rm -f /nix/var/nix/profiles/system && nix-env -p /nix/var/nix/profiles/system --set {prev}")
+          machine.succeed("rm -f /run/health-check-seen && printf pass > /run/health-check-mode")
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == target
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v2"
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == target
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+    '';
+}
