From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Sun, 25 May 2025 11:05:52 +0000
Message-ID: <409348.c2907759092@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2907759092
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeh this has been a long standing issue. I think you can somewhat alleviate this issue by ordering your service after `nss-user-lookup.target` but ideally service users would start resolving earlier. As for upstream systemd having to order after this unit is not required as far as I know. we've had various ideas to fix this issue including socket activation and moving nsncd earlier into the boot chain but those are not implemented yet iirc.

I feel like this helped as I got it less frequently (7 times out of 50 rather than 3 times out of 50), but the issue still persists. I tried to switch between https://github.com/gepbird/nixpkgs/commit/91f2067c5b423543e076a0d6d97b4e28c63c1508 (a fix, based on the previously reproducible bad commit) and the same good commit (https://github.com/NixOS/nixpkgs/commit/063f43f2dbdef86376cc29ad646c45c46e93234c)

I also tried switching between a new good commit (https://github.com/gepbird/nixpkgs/commit/92ca5a9a40657e1ec28964428f3954ddb9c5a947) which is based on the old good commit + the potential fix, and the previous https://github.com/gepbird/nixpkgs/commit/91f2067c5b423543e076a0d6d97b4e28c63c1508. I got 5 out of 50 failures

Here are the logs of the latter test for a single switch-to-configuration:

logs
```console
May 25 12:46:20.199332 gepvm sudo[231392]:      gep : TTY=pts/1 ; PWD=/home/gep/dotfiles ; USER=root ; COMMAND=./fix/bin/switch-to-configuration switch
May 25 12:46:20.211609 gepvm sudo[231392]: pam_unix(sudo:session): session opened for user root(uid=0) by gep(uid=1000)
May 25 12:46:20.665337 gepvm .os-prober-wrapped[231492]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/no*[0-9]
May 25 12:46:20.682929 gepvm 50mounted-tests[231500]: debug: /dev/mapper/no*[0-9] type not recognised; skipping
May 25 12:46:20.685863 gepvm .os-prober-wrapped[231501]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 12:46:20.703657 gepvm .os-prober-wrapped[231506]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/block*[0-9]
May 25 12:46:20.720316 gepvm 50mounted-tests[231514]: debug: /dev/mapper/block*[0-9] type not recognised; skipping
May 25 12:46:20.723130 gepvm .os-prober-wrapped[231515]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 12:46:20.739546 gepvm .os-prober-wrapped[231520]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/devices*[0-9]
May 25 12:46:20.754925 gepvm 50mounted-tests[231528]: debug: /dev/mapper/devices*[0-9] type not recognised; skipping
May 25 12:46:20.759343 gepvm .os-prober-wrapped[231529]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 12:46:20.778174 gepvm .os-prober-wrapped[231534]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/found*[0-9]
May 25 12:46:20.794590 gepvm 50mounted-tests[231542]: debug: /dev/mapper/found*[0-9] type not recognised; skipping
May 25 12:46:20.797958 gepvm .os-prober-wrapped[231543]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 12:46:21.761160 gepvm nixos[231395]: switching to system configuration /nix/store/mdp7jj8l7y4l988ys96777fxa1haijgy-nixos-system-gepvm-25.11.20250525.91f2067
May 25 12:46:21.762894 gepvm systemd[1]: Stopped target Local File Systems.
May 25 12:46:21.769448 gepvm systemd[1]: Stopping Kernel Auditing...
May 25 12:46:21.776825 gepvm nm-dispatcher[230999]: Caught signal 15, shutting down...
May 25 12:46:21.776940 gepvm systemd[1]: Stopping Network Manager Script Dispatcher Service...
May 25 12:46:21.781304 gepvm systemd[1]: Stopping Network Time Synchronization...
May 25 12:46:21.786042 gepvm systemd[1]: Stopping spice-vdagent daemon...
May 25 12:46:21.786558 gepvm spice-vdagentd[231064]: vdagentd quitting, returning status 0
May 25 12:46:21.788747 gepvm systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
May 25 12:46:21.789175 gepvm systemd[1]: Stopped Network Manager Script Dispatcher Service.
May 25 12:46:21.792356 gepvm systemd[1]: spice-vdagentd.service: Deactivated successfully.
May 25 12:46:21.792697 gepvm systemd[1]: Stopped spice-vdagent daemon.
May 25 12:46:21.798520 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231547]: No rules
May 25 12:46:21.800764 gepvm systemd[1]: systemd-timesyncd.service: Deactivated successfully.
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: enabled 0
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: failure 1
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: pid 0
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: rate_limit 0
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: backlog_limit 64
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: lost 0
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: backlog 0
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: backlog_wait_time 60000
May 25 12:46:21.801750 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[231551]: backlog_wait_time_actual 0
May 25 12:46:21.802572 gepvm systemd[1]: Stopped Network Time Synchronization.
May 25 12:46:21.803229 gepvm systemd[1]: systemd-timesyncd.service: Consumed 111ms CPU time, 2.3M memory peak, 832B incoming IP traffic, 686B outgoing IP traffic.
May 25 12:46:21.803911 gepvm systemd[1]: audit.service: Deactivated successfully.
May 25 12:46:21.806445 gepvm systemd[1]: Stopped Kernel Auditing.
May 25 12:46:21.810718 gepvm systemd[1]: Stopping Accounts Service...
May 25 12:46:21.810753 gepvm systemd[1]: mount-pstore.service: Deactivated successfully.
May 25 12:46:21.810973 gepvm systemd[1]: Stopped mount-pstore.service.
May 25 12:46:21.811150 gepvm systemd[1]: systemd-sysctl.service: Deactivated successfully.
May 25 12:46:21.811331 gepvm systemd[1]: Stopped Apply Kernel Variables.
May 25 12:46:21.814441 gepvm systemd[1]: resolvconf.service: Deactivated successfully.
May 25 12:46:21.814835 gepvm systemd[1]: Stopped resolvconf update.
May 25 12:46:21.817523 gepvm systemd[1]: accounts-daemon.service: Deactivated successfully.
May 25 12:46:21.818052 gepvm systemd[1]: Stopped Accounts Service.
May 25 12:46:21.821754 gepvm systemd[1]: logrotate-checkconf.service: Deactivated successfully.
May 25 12:46:21.822044 gepvm systemd[1]: Stopped Logrotate configuration check.
May 25 12:46:21.822495 gepvm systemd[1]: Stopping Userspace Out-Of-Memory (OOM) Killer...
May 25 12:46:21.827838 gepvm systemd[1]: systemd-oomd.service: Deactivated successfully.
May 25 12:46:21.829325 gepvm systemd[1]: Stopped Userspace Out-Of-Memory (OOM) Killer.
May 25 12:46:21.832774 gepvm systemd[1]: kmod-static-nodes.service: Deactivated successfully.
May 25 12:46:21.833090 gepvm systemd[1]: Stopped Create List of Static Device Nodes.
May 25 12:46:21.834161 gepvm systemd[1]: network-setup.service: Deactivated successfully.
May 25 12:46:21.834748 gepvm systemd[1]: Stopped Networking Setup.
May 25 12:46:21.837508 gepvm systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
May 25 12:46:21.839283 gepvm systemd[1]: systemd-hostnamed.socket: Deactivated successfully.
May 25 12:46:21.840171 gepvm systemd[1]: Closed Hostname Service Socket.
May 25 12:46:21.842947 gepvm systemd[1]: Stopping Hostname Service...
May 25 12:46:21.846282 gepvm systemd[1]: Stopping Glance feed dashboard server...
May 25 12:46:21.846728 gepvm systemd[1]: systemd-hostnamed.service: Deactivated successfully.
May 25 12:46:21.847925 gepvm systemd[1]: Stopped Hostname Service.
May 25 12:46:21.855506 gepvm systemd[1]: glance.service: Deactivated successfully.
May 25 12:46:21.868704 gepvm systemd[1]: Stopped Glance feed dashboard server.
May 25 12:46:21.874508 gepvm systemd[1]: Stopping Run the QEMU Guest Agent...
May 25 12:46:21.874529 gepvm systemd[1]: systemd-modules-load.service: Deactivated successfully.
May 25 12:46:21.874721 gepvm systemd[1]: Stopped Load Kernel Modules.
May 25 12:46:21.880782 gepvm systemd[1]: qemu-guest-agent.service: Deactivated successfully.
May 25 12:46:21.881218 gepvm systemd[1]: Stopped Run the QEMU Guest Agent.
May 25 12:46:21.881821 gepvm systemd[1]: systemd-oomd.service: Deactivated successfully.
May 25 12:46:21.885335 gepvm systemd[1]: Stopped Userspace Out-Of-Memory (OOM) Killer.
May 25 12:46:21.890576 gepvm systemd[1]: Stopped target Host and Network Name Lookups.
May 25 12:46:21.890683 gepvm systemd[1]: Stopped target User and Group Name Lookups.
May 25 12:46:21.890779 gepvm systemd[1]: systemd-oomd.socket: Deactivated successfully.
May 25 12:46:21.890907 gepvm systemd[1]: Closed Userspace Out-Of-Memory (OOM) Killer Socket.
May 25 12:46:21.893699 gepvm systemd[1]: Stopping Network Manager...
May 25 12:46:21.893920 gepvm systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
May 25 12:46:21.898341 gepvm systemd[1]: nscd.service: Deactivated successfully.
May 25 12:46:21.899219 gepvm systemd[1]: Stopped Name Service Cache Daemon (nsncd).
May 25 12:46:21.903906 gepvm dbus-daemon[700]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.2581' (uid=0 pid=231000 comm="/nix/store/a1i347akb18lv46w4h1lpdx9fwjr4p28-networ" label="kernel")
May 25 12:46:21.910929 gepvm systemd[1]: Stopped target Remote File Systems.
May 25 12:46:21.911759 gepvm systemd[1]: Stopped target Reactivate sysinit units.
May 25 12:46:21.914095 gepvm systemd[1]: Starting Network Manager Script Dispatcher Service...
May 25 12:46:21.914706 gepvm systemd[1]: systemd-tmpfiles-resetup.service: Deactivated successfully.
May 25 12:46:21.915771 gepvm systemd[1]: Stopped Re-setup tmpfiles on a system that is already running..
May 25 12:46:21.916104 gepvm systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
May 25 12:46:21.916383 gepvm systemd[1]: Stopped Virtual Console Setup.
May 25 12:46:21.940264 gepvm dbus-daemon[700]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
May 25 12:46:21.940874 gepvm systemd[1]: Started Network Manager Script Dispatcher Service.
May 25 12:46:22.399016 gepvm systemd[1]: NetworkManager.service: Deactivated successfully.
May 25 12:46:22.399555 gepvm systemd[1]: Stopped Network Manager.
May 25 12:46:22.399840 gepvm systemd[1]: NetworkManager.service: Consumed 101ms CPU time, 5.3M memory peak, 20K written to disk, 48B outgoing IP traffic.
May 25 12:46:22.779652 gepvm polkitd[230836]: Reloading rules
May 25 12:46:22.779734 gepvm polkitd[230836]: Collecting garbage unconditionally...
May 25 12:46:22.779753 gepvm polkitd[230836]: Loading rules from directory /etc/polkit-1/rules.d
May 25 12:46:22.779798 gepvm polkitd[230836]: Loading rules from directory /run/polkit-1/rules.d
May 25 12:46:22.779829 gepvm polkitd[230836]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
May 25 12:46:22.779858 gepvm polkitd[230836]: Loading rules from directory /usr/local/share/polkit-1/rules.d
May 25 12:46:22.779881 gepvm polkitd[230836]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
May 25 12:46:22.779901 gepvm polkitd[230836]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
May 25 12:46:22.783279 gepvm polkitd[230836]: Finished loading, compiling and executing 4 rules
May 25 12:46:22.783529 gepvm polkitd[230836]: Reloading rules
May 25 12:46:22.783604 gepvm polkitd[230836]: Collecting garbage unconditionally...
May 25 12:46:22.783621 gepvm polkitd[230836]: Loading rules from directory /etc/polkit-1/rules.d
May 25 12:46:22.783662 gepvm polkitd[230836]: Loading rules from directory /run/polkit-1/rules.d
May 25 12:46:22.783692 gepvm polkitd[230836]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
May 25 12:46:22.783714 gepvm polkitd[230836]: Loading rules from directory /usr/local/share/polkit-1/rules.d
May 25 12:46:22.783735 gepvm polkitd[230836]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
May 25 12:46:22.783755 gepvm polkitd[230836]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
May 25 12:46:22.785790 gepvm polkitd[230836]: Finished loading, compiling and executing 4 rules
May 25 12:46:22.800778 gepvm systemd[1]: Reexecution requested from client PID 231395 ('.switch-to-conf') (unit user@1000.service)...
May 25 12:46:22.804553 gepvm systemd[1]: Reexecuting.
May 25 12:46:22.881531 gepvm systemd[1]: systemd 257.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 >
May 25 12:46:22.881654 gepvm systemd[1]: Detected virtualization kvm.
May 25 12:46:22.881690 gepvm systemd[1]: Detected architecture x86-64.
May 25 12:46:23.242240 gepvm systemd[1]: bpf-restrict-fs: LSM BPF program attached
May 25 12:46:23.454256 gepvm systemd[1]: sshd-vsock.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit is not functional until restarted.
May 25 12:46:23.455225 gepvm systemd[1]: sshd-unix-local.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit is not functional until restarted.
May 25 12:46:23.495797 gepvm systemd[1]: Reload requested from client PID 231395 ('.switch-to-conf') (unit user@1000.service)...
May 25 12:46:23.495845 gepvm systemd[1]: Reloading...
May 25 12:46:23.712602 gepvm systemd[1]: sshd-vsock.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit is not functional until restarted.
May 25 12:46:23.713157 gepvm systemd[1]: sshd-unix-local.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit is not functional until restarted.
May 25 12:46:23.714236 gepvm systemd[1]: Reloading finished in 217 ms.
May 25 12:46:23.756705 gepvm systemd[1302]: Reexecution requested from client PID 231728 ('switch-to-confi')...
May 25 12:46:23.758593 gepvm systemd[1302]: Reexecuting.
May 25 12:46:23.924961 gepvm dbus-daemon[1331]: [session uid=78 pid=1331] Successfully activated service 'org.freedesktop.systemd1'
May 25 12:46:23.925734 gepvm systemd[1302]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
May 25 12:46:23.936531 gepvm systemd[1294]: Reexecution requested from client PID 231733 ('switch-to-confi') (unit tmux-spawn-4c40100e-f273-4cb2-a966-2e4279549d4e.scope)...
May 25 12:46:23.938727 gepvm systemd[1294]: Reexecuting.
May 25 12:46:24.104579 gepvm systemd[1294]: Starting Run user-specific NixOS activation...
May 25 12:46:24.137750 gepvm systemd[1294]: Finished Run user-specific NixOS activation.
May 25 12:46:24.148444 gepvm systemd[1]: Starting Re-setup tmpfiles on a system that is already running....
May 25 12:46:24.195501 gepvm systemd[1]: Finished Re-setup tmpfiles on a system that is already running..
May 25 12:46:24.196847 gepvm systemd[1]: Reached target Reactivate sysinit units.
May 25 12:46:24.201747 gepvm systemd[1]: Reloading D-Bus System Message Bus...
May 25 12:46:24.212089 gepvm systemd[1]: Reloading Reset console on configuration changes...
May 25 12:46:24.227752 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 12:46:24.228533 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 12:46:24.230838 gepvm systemd[1]: Starting Virtual Console Setup...
May 25 12:46:24.231659 gepvm dbus-daemon[700]: [system] Reloaded configuration
May 25 12:46:24.231884 gepvm dbus-send[231744]: method return time=1748169984.231840 sender=org.freedesktop.DBus -> destination=:1.2590 serial=3 reply_serial=2
May 25 12:46:24.239232 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 12:46:24.240644 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 12:46:24.243858 gepvm dbus-daemon[700]: [system] Reloaded configuration
May 25 12:46:24.244784 gepvm systemd[1]: Reloaded D-Bus System Message Bus.
May 25 12:46:24.316637 gepvm systemd[1]: Finished Virtual Console Setup.
May 25 12:46:24.319006 gepvm systemd[1]: Reloaded Reset console on configuration changes.
May 25 12:46:24.327128 gepvm systemd[1]: Stopping Nix Daemon...
May 25 12:46:24.329844 gepvm systemd[1]: Stopping Authorization Manager...
May 25 12:46:24.330559 gepvm systemd[1]: nix-daemon.service: Deactivated successfully.
May 25 12:46:24.330769 gepvm systemd[1]: nix-daemon.service: Unit process 10254 (nix-daemon) remains running after unit stopped.
May 25 12:46:24.331066 gepvm systemd[1]: nix-daemon.service: Unit process 10255 (nix-daemon) remains running after unit stopped.
May 25 12:46:24.333077 gepvm systemd[1]: Stopped Nix Daemon.
May 25 12:46:24.333495 gepvm systemd[1]: nix-daemon.service: Consumed 2min 14.127s CPU time, 2.1G memory peak, 356.2M read from disk, 1.1G written to disk.
May 25 12:46:24.337094 gepvm systemd[1]: nix-daemon.service: Found left-over process 10254 (nix-daemon) in control group while starting unit. Ignoring.
May 25 12:46:24.337293 gepvm systemd[1]: nix-daemon.service: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
May 25 12:46:24.337406 gepvm systemd[1]: nix-daemon.service: Found left-over process 10255 (nix-daemon) in control group while starting unit. Ignoring.
May 25 12:46:24.337410 gepvm systemd[1]: nix-daemon.service: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
May 25 12:46:24.338469 gepvm systemd[1]: Started Nix Daemon.
May 25 12:46:24.338783 gepvm sshd[230837]: Received signal 15; terminating.
May 25 12:46:24.339823 gepvm systemd[1]: Stopping SSH Daemon...
May 25 12:46:24.340457 gepvm systemd[1]: polkit.service: Deactivated successfully.
May 25 12:46:24.341734 gepvm systemd[1]: Stopped Authorization Manager.
May 25 12:46:24.346534 gepvm systemd[1]: sshd.service: Deactivated successfully.
May 25 12:46:24.347016 gepvm systemd[1]: Stopped SSH Daemon.
May 25 12:46:24.358823 gepvm systemd[1]: Starting Authorization Manager...
May 25 12:46:24.359040 gepvm systemd[1]: SSH Host Keys Generation was skipped because no trigger condition checks were met.
May 25 12:46:24.362427 gepvm systemd[1]: Started SSH Daemon.
May 25 12:46:24.365864 gepvm systemd-journald[230850]: Journal stopped
May 25 12:46:25.345726 gepvm systemd-journald[230850]: Received SIGTERM from PID 1 (systemd).
May 25 12:46:25.346066 gepvm systemd[1]: Stopping Journal Service...
May 25 12:46:25.346181 gepvm systemd[1]: Stopping Rule-based Manager for Device Events and Files...
May 25 12:46:25.346271 gepvm systemd[1]: systemd-udevd.service: Deactivated successfully.
May 25 12:46:25.346305 gepvm systemd[1]: Stopped Rule-based Manager for Device Events and Files.
May 25 12:46:25.346377 gepvm systemd[1]: Starting Rule-based Manager for Device Events and Files...
May 25 12:46:25.346420 gepvm systemd[1]: Started Authorization Manager.
May 25 12:46:25.346478 gepvm systemd[1]: Started Rule-based Manager for Device Events and Files.
May 25 12:46:25.346510 gepvm systemd[1]: systemd-journald.service: Deactivated successfully.
May 25 12:46:25.346532 gepvm systemd[1]: Stopped Journal Service.
May 25 12:46:25.346555 gepvm systemd[1]: Starting Journal Service...
May 25 12:46:25.346672 gepvm systemd-journald[231773]: Collecting audit messages is enabled.
May 25 12:46:25.346812 gepvm systemd-journald[231773]: Journal started
May 25 12:46:25.346846 gepvm systemd-journald[231773]: System Journal (/var/log/journal/307d58e62be54385afc14f5cdec0e32d) is 115.5M, max 4G, 3.8G free.
May 25 12:46:24.445829 gepvm systemd-udevd[231762]: Using default interface naming scheme 'v257'.
May 25 12:46:24.392451 gepvm sshd[231758]: Server listening on 0.0.0.0 port 22.
May 25 12:46:24.392494 gepvm sshd[231758]: Server listening on :: port 22.
May 25 12:46:24.456551 gepvm polkitd[231757]: Started polkitd version 126
May 25 12:46:25.348375 gepvm systemd[1]: Started Journal Service.
May 25 12:46:24.462884 gepvm polkitd[231757]: Loading rules from directory /etc/polkit-1/rules.d
May 25 12:46:24.463581 gepvm polkitd[231757]: Loading rules from directory /run/polkit-1/rules.d
May 25 12:46:24.463626 gepvm polkitd[231757]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
May 25 12:46:24.463957 gepvm polkitd[231757]: Loading rules from directory /usr/local/share/polkit-1/rules.d
May 25 12:46:24.463982 gepvm polkitd[231757]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
May 25 12:46:24.464005 gepvm polkitd[231757]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
May 25 12:46:24.465733 gepvm polkitd[231757]: Finished loading, compiling and executing 4 rules
May 25 12:46:24.469936 gepvm polkitd[231757]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
May 25 12:46:25.356458 gepvm systemd[1]: Starting mount-pstore.service...
May 25 12:46:25.362862 gepvm systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
May 25 12:46:25.362980 gepvm systemd[1]: Reached target Local File Systems.
May 25 12:46:25.365433 gepvm systemd[1]: Listening on Hostname Service Socket.
May 25 12:46:25.379403 gepvm systemd[1]: Starting Glance feed dashboard server...
May 25 12:46:25.404405 gepvm systemd[1]: Starting Name Service Cache Daemon (nsncd)...
May 25 12:46:25.407796 gepvm systemd[1]: Starting resolvconf update...
May 25 12:46:25.428380 gepvm rv53hcsa0v4r61wi4wvgc9qf4asj9165-glance-start-pre[231789]: install: invalid user 'glance'
May 25 12:46:25.427626 gepvm systemd[1]: glance.service: Control process exited, code=exited, status=1/FAILURE
May 25 12:46:25.427818 gepvm systemd[1]: glance.service: Failed with result 'exit-code'.
May 25 12:46:25.438655 gepvm systemd[1]: Failed to start Glance feed dashboard server.
May 25 12:46:25.452753 gepvm systemd[1]: Starting Load Kernel Modules...
May 25 12:46:25.463594 gepvm nsncd[231783]: May 25 10:46:25.463 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
May 25 12:46:25.468080 gepvm systemd[1]: Starting spice-vdagent daemon...
May 25 12:46:25.468449 gepvm systemd[1]: Started Name Service Cache Daemon (nsncd).
May 25 12:46:25.476087 gepvm systemd[1]: Reached target Host and Network Name Lookups.
May 25 12:46:25.478170 gepvm systemd-modules-load[231800]: Module 'ctr' is built in
May 25 12:46:25.479505 gepvm systemd[1]: Reached target User and Group Name Lookups.
May 25 12:46:25.487047 gepvm systemd[1]: Starting Create List of Static Device Nodes...
May 25 12:46:25.495739 gepvm systemd[1]: Starting Load Kernel Module efi_pstore...
May 25 12:46:25.500748 gepvm systemd[1]: Starting Create SUID/SGID Wrappers...
May 25 12:46:25.500798 gepvm systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
May 25 12:46:25.500898 gepvm systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
May 25 12:46:25.501044 gepvm systemd[1]: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
May 25 12:46:25.501220 gepvm systemd[1]: Save Transient machine-id to Disk was skipped because of an unmet condition check (ConditionPathIsMountPoint=/etc/machine-id).
May 25 12:46:25.515689 gepvm systemd[1]: Starting Network Time Synchronization...
May 25 12:46:25.515724 gepvm systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 25 12:46:25.515820 gepvm systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 25 12:46:25.515982 gepvm systemd[1]: Update is Completed was skipped because no trigger condition checks were met.
May 25 12:46:25.520280 gepvm systemd[1]: Finished Load Kernel Modules.
May 25 12:46:25.523352 gepvm systemd[1]: Finished Create List of Static Device Nodes.
May 25 12:46:25.523859 gepvm systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
May 25 12:46:25.527434 gepvm systemd[1]: Finished Load Kernel Module efi_pstore.
May 25 12:46:25.547411 gepvm systemd[1]: Starting Networking Setup...
May 25 12:46:25.553046 gepvm systemd[1]: Starting Apply Kernel Variables...
May 25 12:46:25.558608 gepvm systemd[1]: Started spice-vdagent daemon.
May 25 12:46:25.568258 gepvm systemd[1]: Reached target Remote File Systems.
May 25 12:46:25.579985 gepvm systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
May 25 12:46:25.588247 gepvm systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
May 25 12:46:25.598185 gepvm systemd[1]: Finished Apply Kernel Variables.
May 25 12:46:25.647148 gepvm systemd[1]: Finished resolvconf update.
May 25 12:46:25.667559 gepvm systemd[1]: Finished Networking Setup.
May 25 12:46:25.689672 gepvm systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 25 12:46:25.715396 gepvm systemd-oomd[231878]: No swap; memory pressure usage will be degraded
May 25 12:46:25.716460 gepvm systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
May 25 12:46:25.760938 gepvm systemd-timesyncd[231897]: The system is configured to read the RTC time in the local time zone. This mode cannot be fully supported. All system time to RTC updates are disabled.
May 25 12:46:25.761697 gepvm systemd-timesyncd[231897]: Disabling NSCD because DNSSEC validation is turned off
May 25 12:46:25.762758 gepvm systemd[1]: Started Network Time Synchronization.
May 25 12:46:25.817523 gepvm systemd-timesyncd[231897]: Contacted time server 82.141.152.3:123 (0.nixos.pool.ntp.org).
May 25 12:46:25.817829 gepvm systemd-timesyncd[231897]: Initial clock synchronization to Sun 2025-05-25 12:46:25.817692 CEST.
May 25 12:46:25.838305 gepvm systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
May 25 12:46:25.838674 gepvm systemd[1]: Finished Create SUID/SGID Wrappers.
May 25 12:46:27.022618 gepvm 9jp02i4p4lrxz51sxiyhz71shr9vb6bc-mount-pstore.sh[231779]: Persistent Storage backend was not registered in time.
May 25 12:46:27.023938 gepvm systemd[1]: Finished mount-pstore.service.
May 25 12:46:27.025306 gepvm systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
May 25 12:46:27.027597 gepvm systemd[1]: Starting Network Manager...
May 25 12:46:27.030670 gepvm systemd[1]: Starting Accounts Service...
May 25 12:46:27.033520 gepvm systemd[1]: Starting Kernel Auditing...
May 25 12:46:27.049700 gepvm systemd[1]: Starting Glance feed dashboard server...
May 25 12:46:27.054715 gepvm systemd[1]: Starting Home Manager environment for gep...
May 25 12:46:27.055705 gepvm c341wfmk7r827k691yp5ynjnv5014xqf-audit-disable[231999]: No rules
May 25 12:46:27.070478 gepvm systemd-timesyncd[231897]: Contacted time server 82.141.152.3:123 (0.nixos.pool.ntp.org).
May 25 12:46:27.071308 gepvm systemd[1]: Starting Logrotate configuration check...
May 25 12:46:27.076506 gepvm systemd[1]: Started Run the QEMU Guest Agent.
May 25 12:46:27.081884 gepvm systemd[1]: Finished Kernel Auditing.
May 25 12:46:27.097335 gepvm systemd-timesyncd[231897]: Contacted time server 82.141.152.3:123 (0.nixos.pool.ntp.org).
May 25 12:46:27.101336 gepvm logrotate[232005]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
May 25 12:46:27.101336 gepvm logrotate[232005]: reading config file /nix/store/l0lr4ndm17v9p5aq0w23a36xpm049zwr-logrotate.conf
May 25 12:46:27.106130 gepvm logrotate[232005]: note: 'monthly' overrides previously specified 'weekly'
May 25 12:46:27.114258 gepvm systemd-timesyncd[231897]: Contacted time server 82.141.152.3:123 (0.nixos.pool.ntp.org).
May 25 12:46:27.116021 gepvm logrotate[232005]: Reading state from file: /var/lib/logrotate.status
May 25 12:46:27.116021 gepvm logrotate[232005]: Allocating hash table for state file, size 64 entries
May 25 12:46:27.116021 gepvm logrotate[232005]: Creating new state
May 25 12:46:27.116021 gepvm logrotate[232005]: Creating new state
May 25 12:46:27.116021 gepvm logrotate[232005]: Handling 2 logs
May 25 12:46:27.116021 gepvm logrotate[232005]: rotating pattern: "/var/log/btmp" monthly empty log files are not rotated, only log files >= 1048576 bytes are rotated, (1 rotations), old logs are removed
May 25 12:46:27.116021 gepvm logrotate[232005]: considering log /var/log/btmp
May 25 12:46:27.116021 gepvm logrotate[232005]:   Now: 2025-05-25 12:46
May 25 12:46:27.116021 gepvm logrotate[232005]:   Last rotated at 2024-01-12 21:00
May 25 12:46:27.116021 gepvm logrotate[232005]:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
May 25 12:46:27.116021 gepvm logrotate[232005]: rotating pattern: "/var/log/wtmp" monthly empty log files are not rotated, only log files >= 1048576 bytes are rotated, (1 rotations), old logs are removed
May 25 12:46:27.116021 gepvm logrotate[232005]: considering log /var/log/wtmp
May 25 12:46:27.116021 gepvm logrotate[232005]:   Now: 2025-05-25 12:46
May 25 12:46:27.116021 gepvm logrotate[232005]:   Last rotated at 2024-01-12 21:00
May 25 12:46:27.116021 gepvm logrotate[232005]:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
May 25 12:46:27.119770 gepvm systemd[1]: Finished Logrotate configuration check.
May 25 12:46:27.124103 gepvm dbus-daemon[700]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.2595' (uid=0 pid=231991 comm="/nix/store/4jwa8pq2vi8cbng30rvcjj4ry6xvpghn-networ" label="kernel")
May 25 12:46:27.130931 gepvm systemd[1]: Starting Hostname Service...
May 25 12:46:27.155163 gepvm hm-activate-gep[231998]: Starting Home Manager activation
May 25 12:46:27.233422 gepvm nix-daemon[231753]: accepted connection from pid 232023, user gep (trusted)
May 25 12:46:27.176256 gepvm systemd-timesyncd[231897]: Contacted time server 82.141.152.3:123 (0.nixos.pool.ntp.org).
May 25 12:46:27.196473 gepvm systemd[1]: Started Glance feed dashboard server.
May 25 12:46:27.200754 gepvm systemd-timesyncd[231897]: Contacted time server 82.141.152.3:123 (0.nixos.pool.ntp.org).
May 25 12:46:27.233820 gepvm systemd-timesyncd[231897]: Contacted time server 82.141.152.3:123 (0.nixos.pool.ntp.org).
May 25 12:46:27.271531 gepvm accounts-daemon[231992]: started daemon version 23.13.9
May 25 12:46:27.274862 gepvm systemd[1]: Started Accounts Service.
May 25 12:46:27.284283 gepvm systemd[1]: Started Hostname Service.
May 25 12:46:27.285638 gepvm dbus-daemon[700]: [system] Successfully activated service 'org.freedesktop.hostname1'
May 25 12:46:27.316573 gepvm systemd[1]: Started Network Manager.
May 25 12:46:27.330075 gepvm dbus-daemon[700]: [system] Activating via systemd: service name='org.freedesktop.resolve1' unit='dbus-org.freedesktop.resolve1.service' requested by ':1.2595' (uid=0 pid=231991 comm="/nix/store/4jwa8pq2vi8cbng30rvcjj4ry6xvpghn-networ" label="kernel")
May 25 12:46:27.330690 gepvm dbus-daemon[700]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not found.
May 25 12:46:27.356515 gepvm glance[232025]: 2025/05/25 12:46:27 Starting server on 127.0.0.1:8080 (base-url: "", assets-path: "")
May 25 12:46:27.363680 gepvm nix-daemon[231753]: accepted connection from pid 232041, user gep (trusted)
May 25 12:46:27.382144 gepvm hm-activate-gep[231998]: Activating checkFilesChanged
May 25 12:46:27.385985 gepvm hm-activate-gep[231998]: Activating checkLinkTargets
May 25 12:46:27.501793 gepvm hm-activate-gep[231998]: Activating writeBoundary
May 25 12:46:27.503845 gepvm hm-activate-gep[231998]: Creating new profile generation
May 25 12:46:27.542082 gepvm nix-daemon[231753]: accepted connection from pid 232110, user gep (trusted)
May 25 12:46:27.555762 gepvm hm-activate-gep[231998]: Activating installPackages
May 25 12:46:27.589104 gepvm hm-activate-gep[232118]: replacing old 'home-manager-path'
May 25 12:46:27.589104 gepvm hm-activate-gep[232118]: installing 'home-manager-path'
May 25 12:46:27.590704 gepvm nix-daemon[231753]: accepted connection from pid 232118, user gep (trusted)
May 25 12:46:27.606964 gepvm hm-activate-gep[231998]: Activating dconfSettings
May 25 12:46:27.627838 gepvm hm-activate-gep[231998]: Activating linkGeneration
May 25 12:46:27.629160 gepvm hm-activate-gep[231998]: Cleaning up orphan links from /home/gep
May 25 12:46:27.646668 gepvm hm-activate-gep[231998]: Creating home file links in /home/gep
May 25 12:46:27.677739 gepvm dbus-daemon[1629]: [session uid=1000 pid=1629] Reloaded configuration
May 25 12:46:27.679488 gepvm dbus-daemon[1629]: [session uid=1000 pid=1629] Reloaded configuration
May 25 12:46:27.897890 gepvm hm-activate-gep[231998]: Activating onFilesChange
May 25 12:46:27.923295 gepvm hm-activate-gep[231998]: Activating reloadSystemd
May 25 12:46:27.959266 gepvm hm-activate-gep[232252]: Stopping units: ssh-agent.service
May 25 12:46:27.960716 gepvm ssh-agent[231333]: exiting on signal 15
May 25 12:46:27.960635 gepvm systemd[1294]: Stopping SSH authentication agent...
May 25 12:46:27.961649 gepvm systemd[1294]: ssh-agent.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
May 25 12:46:27.961754 gepvm systemd[1294]: ssh-agent.service: Failed with result 'exit-code'.
May 25 12:46:27.962885 gepvm systemd[1294]: Stopped SSH authentication agent.
May 25 12:46:27.965046 gepvm systemd[1294]: Reload requested from client PID 232252 ('sd-switch')...
May 25 12:46:27.965122 gepvm systemd[1294]: Reloading...
May 25 12:46:28.072166 gepvm systemd[1294]: Reloading finished in 106 ms.
May 25 12:46:28.083223 gepvm hm-activate-gep[232252]: Starting units: ssh-agent.service
May 25 12:46:28.086275 gepvm systemd[1294]: Started SSH authentication agent.
May 25 12:46:28.094306 gepvm hm-activate-gep[231998]: Activating xfconfSettings
May 25 12:46:28.109934 gepvm ssh-agent[232263]: SSH_AUTH_SOCK=/run/user/1000/ssh-agent; export SSH_AUTH_SOCK;
May 25 12:46:28.109934 gepvm ssh-agent[232263]: echo Agent pid 232263;
May 25 12:46:28.241458 gepvm nix-daemon[231753]: accepted connection from pid 232316, user gep (trusted)
May 25 12:46:28.252981 gepvm systemd[1]: home-manager-gep.service: Deactivated successfully.
May 25 12:46:28.254284 gepvm systemd[1]: Finished Home Manager environment for gep.
May 25 12:46:28.511265 gepvm nixos[231395]: switching to system configuration /nix/store/mdp7jj8l7y4l988ys96777fxa1haijgy-nixos-system-gepvm-25.11.20250525.91f2067 failed (status 4)
May 25 12:46:28.512564 gepvm sudo[231392]: pam_unix(sudo:session): session closed for user root
```
Edit: from the above logs it still starts glance first then nsncd

log lines containing glance or nscd
```console
May 25 12:46:21.846282 gepvm systemd[1]: Stopping glance feed dashboard server...
May 25 12:46:21.855506 gepvm systemd[1]: glance.service: Deactivated successfully.
May 25 12:46:21.868704 gepvm systemd[1]: Stopped glance feed dashboard server.
May 25 12:46:21.893920 gepvm systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
May 25 12:46:21.899219 gepvm systemd[1]: Stopped Name Service Cache Daemon (nsncd).
May 25 12:46:25.379403 gepvm systemd[1]: Starting glance feed dashboard server...
May 25 12:46:25.404405 gepvm systemd[1]: Starting Name Service Cache Daemon (nsncd)...
May 25 12:46:25.428380 gepvm rv53hcsa0v4r61wi4wvgc9qf4asj9165-glance-start-pre[231789]: install: invalid user 'glance'
May 25 12:46:25.427626 gepvm systemd[1]: glance.service: Control process exited, code=exited, status=1/FAILURE
May 25 12:46:25.427818 gepvm systemd[1]: glance.service: Failed with result 'exit-code'.
May 25 12:46:25.438655 gepvm systemd[1]: Failed to start glance feed dashboard server.
May 25 12:46:25.463594 gepvm nsncd[231783]: May 25 10:46:25.463 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
May 25 12:46:25.468449 gepvm systemd[1]: Started Name Service Cache Daemon (nsncd).
May 25 12:46:27.049700 gepvm systemd[1]: Starting glance feed dashboard server...
May 25 12:46:27.196473 gepvm systemd[1]: Started glance feed dashboard server.
May 25 12:46:27.356515 gepvm glance[232025]: 2025/05/25 12:46:27 Starting server on 127.0.0.1:8080 (base-url: "", assets-path: "")
```
Edit 2: the same thing happens when I use `after = [ "network.target" "nscd.service" ];`
