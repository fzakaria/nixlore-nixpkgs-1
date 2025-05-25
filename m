From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Sun, 25 May 2025 08:21:40 +0000
Message-ID: <409348.c2907686499@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2907686499
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything in the logs about nsncd when you reproduce it?

Yes, `nscd` service is restarted when switching from that months old nixpkgs to an up-to-date one, here are the logs with precise time stamps:

log of glance.service
```console
May 25 10:11:27.441753 gepvm systemd[1]: Stopping Glance feed dashboard server...
░░ Subject: A stop job for unit glance.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A stop job for unit glance.service has begun execution.
░░
░░ The job identifier is 8443.
May 25 10:11:27.449282 gepvm systemd[1]: glance.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit glance.service has successfully entered the 'dead' state.
May 25 10:11:27.450093 gepvm systemd[1]: Stopped Glance feed dashboard server.
░░ Subject: A stop job for unit glance.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A stop job for unit glance.service has finished.
░░
░░ The job identifier is 8443 and the job result is done.
May 25 10:11:31.498145 gepvm systemd[1]: Starting Glance feed dashboard server...
░░ Subject: A start job for unit glance.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit glance.service has begun execution.
░░
░░ The job identifier is 9158.
May 25 10:11:31.541156 gepvm rv53hcsa0v4r61wi4wvgc9qf4asj9165-glance-start-pre[7906]: install: invalid user 'glance'
May 25 10:11:31.543474 gepvm systemd[1]: glance.service: Control process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ An ExecStartPre= process belonging to unit glance.service has exited.
░░
░░ The process' exit code is 'exited' and its exit status is 1.
May 25 10:11:31.543676 gepvm systemd[1]: glance.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit glance.service has entered the 'failed' state with result 'exit-code'.
May 25 10:11:31.545265 gepvm systemd[1]: Failed to start Glance feed dashboard server.
░░ Subject: A start job for unit glance.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit glance.service has finished with a failure.
░░
░░ The job identifier is 9158 and the job result is failed.
```
log of nscd.service
```console
May 25 10:11:27.428515 gepvm systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
░░ Subject: A stop job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A stop job for unit nscd.service has begun execution.
░░
░░ The job identifier is 8436.
May 25 10:11:27.430064 gepvm systemd[1]: nscd.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit nscd.service has successfully entered the 'dead' state.
May 25 10:11:27.431271 gepvm systemd[1]: Stopped Name Service Cache Daemon (nsncd).
░░ Subject: A stop job for unit nscd.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A stop job for unit nscd.service has finished.
░░
░░ The job identifier is 8436 and the job result is done.
May 25 10:11:31.515812 gepvm systemd[1]: Starting Name Service Cache Daemon (nsncd)...
░░ Subject: A start job for unit nscd.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit nscd.service has begun execution.
░░
░░ The job identifier is 8955.
May 25 10:11:31.545377 gepvm nsncd[7889]: May 25 08:11:31.545 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/sock>
May 25 10:11:31.548892 gepvm systemd[1]: Started Name Service Cache Daemon (nsncd).
░░ Subject: A start job for unit nscd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit nscd.service has finished successfully.
░░
░░ The job identifier is 8955.
```
full system log during switch-to-configuration
```console
May 25 10:11:26.435326 gepvm sudo[7317]:      gep : TTY=pts/1 ; PWD=/home/gep/dotfiles ; USER=root ; COMMAND=./bad/bin/switch-to-configuration switch
May 25 10:11:26.458869 gepvm sudo[7317]: pam_unix(sudo:session): session opened for user root(uid=0) by gep(uid=1000)
May 25 10:11:26.868950 gepvm .os-prober-wrapped[7417]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/no*[0-9]
May 25 10:11:26.882383 gepvm 50mounted-tests[7425]: debug: /dev/mapper/no*[0-9] type not recognised; skipping
May 25 10:11:26.884637 gepvm .os-prober-wrapped[7426]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 10:11:26.898643 gepvm .os-prober-wrapped[7431]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/block*[0-9]
May 25 10:11:26.912470 gepvm 50mounted-tests[7439]: debug: /dev/mapper/block*[0-9] type not recognised; skipping
May 25 10:11:26.915206 gepvm .os-prober-wrapped[7440]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 10:11:26.928730 gepvm .os-prober-wrapped[7445]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/devices*[0-9]
May 25 10:11:26.941703 gepvm 50mounted-tests[7453]: debug: /dev/mapper/devices*[0-9] type not recognised; skipping
May 25 10:11:26.944168 gepvm .os-prober-wrapped[7454]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 10:11:26.957863 gepvm .os-prober-wrapped[7459]: debug: running /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests on /dev/mapper/found*[0-9]
May 25 10:11:26.970923 gepvm 50mounted-tests[7467]: debug: /dev/mapper/found*[0-9] type not recognised; skipping
May 25 10:11:26.973287 gepvm .os-prober-wrapped[7468]: debug: os detected by /nix/store/qy0qd4bcx2j7r4kjaw37m5yj3xyanz3h-os-prober-1.83/lib/os-probes/50mounted-tests
May 25 10:11:27.392493 gepvm nixos[7320]: switching to system configuration /nix/store/9308k3d02np69g10zjpvldmfnzagzlxc-nixos-system-gepvm-25.11.20250523.063f43f
May 25 10:11:27.394529 gepvm systemd[1]: Stopping Userspace Out-Of-Memory (OOM) Killer...
May 25 10:11:27.396428 gepvm systemd[1]: systemd-oomd.service: Deactivated successfully.
May 25 10:11:27.397316 gepvm systemd[1]: Stopped Userspace Out-Of-Memory (OOM) Killer.
May 25 10:11:27.399535 gepvm systemd[1]: Stopping Network Manager...
May 25 10:11:27.403005 gepvm systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
May 25 10:11:27.403145 gepvm dbus-daemon[700]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested b>
May 25 10:11:27.408031 gepvm systemd[1]: Starting Network Manager Script Dispatcher Service...
May 25 10:11:27.408210 gepvm systemd[1]: mount-pstore.service: Deactivated successfully.
May 25 10:11:27.408400 gepvm systemd[1]: Stopped mount-pstore.service.
May 25 10:11:27.410643 gepvm systemd[1]: Stopping Accounts Service...
May 25 10:11:27.412626 gepvm systemd[1]: systemd-oomd.service: Deactivated successfully.
May 25 10:11:27.413034 gepvm systemd[1]: Stopped Userspace Out-Of-Memory (OOM) Killer.
May 25 10:11:27.415326 gepvm systemd[1]: accounts-daemon.service: Deactivated successfully.
May 25 10:11:27.425366 gepvm systemd[1]: Stopped Accounts Service.
May 25 10:11:27.427736 gepvm systemd[1]: Stopped target Host and Network Name Lookups.
May 25 10:11:27.427847 gepvm systemd[1]: Stopped target User and Group Name Lookups.
May 25 10:11:27.427931 gepvm systemd[1]: Stopped target Remote File Systems.
May 25 10:11:27.428025 gepvm systemd[1]: systemd-oomd.socket: Deactivated successfully.
May 25 10:11:27.428153 gepvm systemd[1]: Closed Userspace Out-Of-Memory (OOM) Killer Socket.
May 25 10:11:27.428515 gepvm systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
May 25 10:11:27.428536 gepvm systemd[1]: systemd-sysctl.service: Deactivated successfully.
May 25 10:11:27.428694 gepvm systemd[1]: Stopped Apply Kernel Variables.
May 25 10:11:27.430064 gepvm systemd[1]: nscd.service: Deactivated successfully.
May 25 10:11:27.431271 gepvm systemd[1]: Stopped Name Service Cache Daemon (nsncd).
May 25 10:11:27.435640 gepvm spice-vdagentd[6809]: vdagentd quitting, returning status 0
May 25 10:11:27.436152 gepvm systemd[1]: Stopping spice-vdagent daemon...
May 25 10:11:27.437610 gepvm systemd[1]: spice-vdagentd.service: Deactivated successfully.
May 25 10:11:27.437976 gepvm systemd[1]: Stopped spice-vdagent daemon.
May 25 10:11:27.438102 gepvm dbus-daemon[700]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
May 25 10:11:27.440151 gepvm systemd[1]: Started Network Manager Script Dispatcher Service.
May 25 10:11:27.441753 gepvm systemd[1]: Stopping Glance feed dashboard server...
May 25 10:11:27.442150 gepvm systemd[1]: kmod-static-nodes.service: Deactivated successfully.
May 25 10:11:27.442374 gepvm systemd[1]: Stopped Create List of Static Device Nodes.
May 25 10:11:27.442693 gepvm systemd[1]: Stopping Run the QEMU Guest Agent...
May 25 10:11:27.445198 gepvm systemd[1]: qemu-guest-agent.service: Deactivated successfully.
May 25 10:11:27.445638 gepvm systemd[1]: Stopped Run the QEMU Guest Agent.
May 25 10:11:27.447973 gepvm systemd[1]: logrotate-checkconf.service: Deactivated successfully.
May 25 10:11:27.448161 gepvm systemd[1]: Stopped Logrotate configuration check.
May 25 10:11:27.448531 gepvm systemd[1]: systemd-modules-load.service: Deactivated successfully.
May 25 10:11:27.448691 gepvm systemd[1]: Stopped Load Kernel Modules.
May 25 10:11:27.449282 gepvm systemd[1]: glance.service: Deactivated successfully.
May 25 10:11:27.450093 gepvm systemd[1]: Stopped Glance feed dashboard server.
May 25 10:11:27.455160 gepvm systemd[1]: Stopped target Reactivate sysinit units.
May 25 10:11:27.457436 gepvm systemd[1]: Stopping Kernel Auditing...
May 25 10:11:27.457484 gepvm systemd[1]: systemd-tmpfiles-resetup.service: Deactivated successfully.
May 25 10:11:27.457662 gepvm systemd[1]: Stopped Re-setup tmpfiles on a system that is already running..
May 25 10:11:27.459870 gepvm systemd[1]: network-setup.service: Deactivated successfully.
May 25 10:11:27.460061 gepvm systemd[1]: Stopped Networking Setup.
May 25 10:11:27.461570 gepvm systemd[1]: resolvconf.service: Deactivated successfully.
May 25 10:11:27.461772 gepvm systemd[1]: Stopped resolvconf update.
May 25 10:11:27.463400 gepvm systemd[1]: Stopped target Local File Systems.
May 25 10:11:27.464983 gepvm systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
May 25 10:11:27.465219 gepvm systemd[1]: Stopped Virtual Console Setup.
May 25 10:11:27.466849 gepvm systemd[1]: Stopping Network Time Synchronization...
May 25 10:11:27.476855 gepvm systemd[1]: systemd-timesyncd.service: Deactivated successfully.
May 25 10:11:27.479433 gepvm systemd[1]: Stopped Network Time Synchronization.
May 25 10:11:27.479607 gepvm systemd[1]: systemd-timesyncd.service: Consumed 115ms CPU time, 2.2M memory peak, 452B incoming IP traffic, 306B outgoing IP traffic.
May 25 10:11:27.484464 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7489]: No rules
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: enabled 0
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: failure 1
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: pid 0
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: rate_limit 0
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: backlog_limit 64
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: lost 0
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: backlog 0
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: backlog_wait_time 60000
May 25 10:11:27.486145 gepvm 4hzc3raj0ximhkkaz5k7i1dh1s15v23r-audit-stop[7492]: backlog_wait_time_actual 0
May 25 10:11:27.487259 gepvm systemd[1]: audit.service: Deactivated successfully.
May 25 10:11:27.487570 gepvm systemd[1]: Stopped Kernel Auditing.
May 25 10:11:27.719670 gepvm systemd[1]: NetworkManager.service: Deactivated successfully.
May 25 10:11:27.721289 gepvm systemd[1]: Stopped Network Manager.
May 25 10:11:27.721806 gepvm systemd[1]: NetworkManager.service: Consumed 97ms CPU time, 5.1M memory peak, 20K written to disk, 288B outgoing IP traffic.
May 25 10:11:28.021259 gepvm polkitd[6706]: Reloading rules
May 25 10:11:28.021364 gepvm polkitd[6706]: Collecting garbage unconditionally...
May 25 10:11:28.021382 gepvm polkitd[6706]: Loading rules from directory /etc/polkit-1/rules.d
May 25 10:11:28.021441 gepvm polkitd[6706]: Loading rules from directory /run/polkit-1/rules.d
May 25 10:11:28.021471 gepvm polkitd[6706]: Error opening rules directory: Error opening directory â/run/polkit-1/rules.dâ: No such file or directory (g-file-error-quark, 4)
May 25 10:11:28.021499 gepvm polkitd[6706]: Loading rules from directory /usr/local/share/polkit-1/rules.d
May 25 10:11:28.021520 gepvm polkitd[6706]: Error opening rules directory: Error opening directory â/usr/local/share/polkit-1/rules.dâ: No such file or directory (g-file-error-quark, 4)
May 25 10:11:28.021540 gepvm polkitd[6706]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
May 25 10:11:28.022683 gepvm polkitd[6706]: Finished loading, compiling and executing 4 rules
May 25 10:11:28.022848 gepvm polkitd[6706]: Reloading rules
May 25 10:11:28.022877 gepvm polkitd[6706]: Collecting garbage unconditionally...
May 25 10:11:28.022892 gepvm polkitd[6706]: Loading rules from directory /etc/polkit-1/rules.d
May 25 10:11:28.022933 gepvm polkitd[6706]: Loading rules from directory /run/polkit-1/rules.d
May 25 10:11:28.022960 gepvm polkitd[6706]: Error opening rules directory: Error opening directory â/run/polkit-1/rules.dâ: No such file or directory (g-file-error-quark, 4)
May 25 10:11:28.022981 gepvm polkitd[6706]: Loading rules from directory /usr/local/share/polkit-1/rules.d
May 25 10:11:28.023001 gepvm polkitd[6706]: Error opening rules directory: Error opening directory â/usr/local/share/polkit-1/rules.dâ: No such file or directory (g-file-error-quark, 4)
May 25 10:11:28.023021 gepvm polkitd[6706]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
May 25 10:11:28.024033 gepvm polkitd[6706]: Finished loading, compiling and executing 4 rules
May 25 10:11:28.038286 gepvm systemd[1]: Reexecution requested from client PID 7320 ('.switch-to-conf') (unit user@1000.service)...
May 25 10:11:28.041996 gepvm systemd[1]: Reexecuting.
May 25 10:11:28.096259 gepvm systemd[1]: systemd 257.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTI>
May 25 10:11:28.096377 gepvm systemd[1]: Detected virtualization kvm.
May 25 10:11:28.096410 gepvm systemd[1]: Detected architecture x86-64.
May 25 10:11:28.231256 gepvm systemd[1]: bpf-restrict-fs: LSM BPF program attached
May 25 10:11:28.396270 gepvm systemd[1]: sshd-unix-local.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit i>
May 25 10:11:28.396378 gepvm systemd[1]: sshd-vsock.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit is not>
May 25 10:11:28.426824 gepvm systemd[1]: Reload requested from client PID 7320 ('.switch-to-conf') (unit user@1000.service)...
May 25 10:11:28.426843 gepvm systemd[1]: Reloading...
May 25 10:11:28.599581 gepvm systemd[1]: sshd-unix-local.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit i>
May 25 10:11:28.599881 gepvm systemd[1]: sshd-vsock.socket: Socket unit configuration has changed while unit has been running, no open socket file descriptor left. The socket unit is not>
May 25 10:11:28.601018 gepvm systemd[1]: Reloading finished in 173 ms.
May 25 10:11:28.621483 gepvm systemd[1302]: Reexecution requested from client PID 7645 ('switch-to-confi')...
May 25 10:11:28.622908 gepvm systemd[1302]: Reexecuting.
May 25 10:11:28.744494 gepvm dbus-daemon[1331]: [session uid=78 pid=1331] Successfully activated service 'org.freedesktop.systemd1'
May 25 10:11:28.745012 gepvm systemd[1302]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
May 25 10:11:28.751070 gepvm systemd[1294]: Reexecution requested from client PID 7650 ('switch-to-confi') (unit tmux-spawn-4c40100e-f273-4cb2-a966-2e4279549d4e.scope)...
May 25 10:11:28.752788 gepvm systemd[1294]: Reexecuting.
May 25 10:11:28.886159 gepvm dbus-daemon[1629]: [session uid=1000 pid=1629] Successfully activated service 'org.freedesktop.systemd1'
May 25 10:11:28.888405 gepvm systemd[1294]: Starting Run user-specific NixOS activation...
May 25 10:11:28.916479 gepvm systemd[1294]: Finished Run user-specific NixOS activation.
May 25 10:11:28.923345 gepvm systemd[1]: Starting Re-setup tmpfiles on a system that is already running....
May 25 10:11:28.970342 gepvm systemd[1]: Finished Re-setup tmpfiles on a system that is already running..
May 25 10:11:28.972448 gepvm systemd[1]: Reached target Reactivate sysinit units.
May 25 10:11:28.976716 gepvm systemd[1]: Reloading D-Bus System Message Bus...
May 25 10:11:28.982024 gepvm systemd[1]: Reloading Reset console on configuration changes...
May 25 10:11:29.007416 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 10:11:29.008105 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 10:11:29.009423 gepvm systemd[1]: Starting Virtual Console Setup...
May 25 10:11:29.010900 gepvm dbus-daemon[700]: [system] Reloaded configuration
May 25 10:11:29.011086 gepvm dbus-send[7661]: method return time=1748160689.011050 sender=org.freedesktop.DBus -> destination=:1.100 serial=3 reply_serial=2
May 25 10:11:29.015317 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 10:11:29.016012 gepvm dbus-daemon[700]: Unknown username "nm-openconnect" in message bus configuration file
May 25 10:11:29.018607 gepvm dbus-daemon[700]: [system] Reloaded configuration
May 25 10:11:29.018903 gepvm systemd[1]: Reloaded D-Bus System Message Bus.
May 25 10:11:29.086575 gepvm systemd[1]: Finished Virtual Console Setup.
May 25 10:11:29.088669 gepvm systemd[1]: Reloaded Reset console on configuration changes.
May 25 10:11:29.092958 gepvm systemd[1]: Stopping Nix Daemon...
May 25 10:11:29.095863 gepvm systemd[1]: Stopping Authorization Manager...
May 25 10:11:29.096341 gepvm systemd[1]: nix-daemon.service: Deactivated successfully.
May 25 10:11:29.096744 gepvm systemd[1]: Stopped Nix Daemon.
May 25 10:11:29.104325 gepvm systemd[1]: Stopping Journal Service...
May 25 10:11:29.104403 gepvm systemd-journald[6722]: Received SIGTERM from PID 1 (systemd).
May 25 10:11:29.103643 gepvm systemd[1]: Started Nix Daemon.
May 25 10:11:29.103949 gepvm sshd[6710]: Received signal 15; terminating.
May 25 10:11:29.103923 gepvm systemd[1]: Stopping SSH Daemon...
May 25 10:11:29.104866 gepvm systemd-journald[6722]: Journal stopped
May 25 10:11:29.775815 gepvm systemd[1]: polkit.service: Deactivated successfully.
May 25 10:11:29.776785 gepvm systemd[1]: Stopped Authorization Manager.
May 25 10:11:29.776910 gepvm systemd[1]: sshd.service: Deactivated successfully.
May 25 10:11:29.777086 gepvm systemd[1]: Stopped SSH Daemon.
May 25 10:11:29.777226 gepvm systemd[1]: Starting Authorization Manager...
May 25 10:11:29.777402 gepvm systemd[1]: SSH Host Keys Generation was skipped because no trigger condition checks were met.
May 25 10:11:29.777524 gepvm systemd[1]: Started SSH Daemon.
May 25 10:11:29.777658 gepvm systemd[1]: Stopping Rule-based Manager for Device Events and Files...
May 25 10:11:29.777831 gepvm systemd[1]: systemd-udevd.service: Deactivated successfully.
May 25 10:11:29.777967 gepvm systemd[1]: Stopped Rule-based Manager for Device Events and Files.
May 25 10:11:29.778097 gepvm systemd[1]: Starting Rule-based Manager for Device Events and Files...
May 25 10:11:29.778300 gepvm systemd[1]: Started Authorization Manager.
May 25 10:11:29.778415 gepvm systemd[1]: Started Rule-based Manager for Device Events and Files.
May 25 10:11:29.778547 gepvm systemd[1]: systemd-journald.service: Deactivated successfully.
May 25 10:11:29.778667 gepvm systemd[1]: Stopped Journal Service.
May 25 10:11:29.778773 gepvm systemd[1]: Starting Journal Service...
May 25 10:11:29.779085 gepvm systemd-journald[7690]: Collecting audit messages is enabled.
May 25 10:11:29.779619 gepvm systemd-journald[7690]: Journal started
May 25 10:11:29.779749 gepvm systemd-journald[7690]: System Journal (/var/log/journal/307d58e62be54385afc14f5cdec0e32d) is 75.5M, max 4G, 3.9G free.
May 25 10:11:29.182229 gepvm systemd-udevd[7679]: Using default interface naming scheme 'v257'.
May 25 10:11:29.147861 gepvm sshd[7677]: Server listening on 0.0.0.0 port 22.
May 25 10:11:29.782973 gepvm systemd[1]: Started Journal Service.
May 25 10:11:29.147902 gepvm sshd[7677]: Server listening on :: port 22.
May 25 10:11:29.184796 gepvm polkitd[7676]: Started polkitd version 126
May 25 10:11:29.189849 gepvm polkitd[7676]: Loading rules from directory /etc/polkit-1/rules.d
May 25 10:11:29.190217 gepvm polkitd[7676]: Loading rules from directory /run/polkit-1/rules.d
May 25 10:11:29.190308 gepvm polkitd[7676]: Error opening rules directory: Error opening directory â/run/polkit-1/rules.dâ: No such file or directory (g-file-error-quark, 4)
May 25 10:11:29.190623 gepvm polkitd[7676]: Loading rules from directory /usr/local/share/polkit-1/rules.d
May 25 10:11:29.190647 gepvm polkitd[7676]: Error opening rules directory: Error opening directory â/usr/local/share/polkit-1/rules.dâ: No such file or directory (g-file-error-quark, 4)
May 25 10:11:29.190673 gepvm polkitd[7676]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
May 25 10:11:29.191993 gepvm polkitd[7676]: Finished loading, compiling and executing 4 rules
May 25 10:11:29.193119 gepvm polkitd[7676]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
May 25 10:11:29.799354 gepvm systemd[1]: Starting resolvconf update...
May 25 10:11:29.805909 gepvm systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
May 25 10:11:29.806092 gepvm systemd[1]: Reached target Local File Systems.
May 25 10:11:29.811982 gepvm systemd[1]: Reached target Remote File Systems.
May 25 10:11:29.830977 gepvm systemd[1]: Starting Create List of Static Device Nodes...
May 25 10:11:29.832581 gepvm systemd[1]: Starting Load Kernel Module efi_pstore...
May 25 10:11:29.834063 gepvm systemd[1]: Starting mount-pstore.service...
May 25 10:11:29.839260 gepvm systemd[1]: Starting Create SUID/SGID Wrappers...
May 25 10:11:29.839304 gepvm systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
May 25 10:11:29.839405 gepvm systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocati>
May 25 10:11:29.839533 gepvm systemd[1]: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
May 25 10:11:29.839661 gepvm systemd[1]: Save Transient machine-id to Disk was skipped because of an unmet condition check (ConditionPathIsMountPoint=/etc/machine-id).
May 25 10:11:29.848149 gepvm systemd[1]: Starting Load Kernel Modules...
May 25 10:11:29.851359 gepvm systemd[1]: Starting Network Time Synchronization...
May 25 10:11:29.851394 gepvm systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 25 10:11:29.851483 gepvm systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 25 10:11:29.851641 gepvm systemd[1]: Update is Completed was skipped because no trigger condition checks were met.
May 25 10:11:29.855042 gepvm systemd[1]: Finished Create List of Static Device Nodes.
May 25 10:11:29.855857 gepvm systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
May 25 10:11:29.856150 gepvm systemd[1]: Finished Load Kernel Module efi_pstore.
May 25 10:11:29.871873 gepvm systemd-modules-load[7708]: Module 'ctr' is built in
May 25 10:11:29.875399 gepvm systemd[1]: Finished Load Kernel Modules.
May 25 10:11:29.879964 gepvm systemd[1]: Starting Apply Kernel Variables...
May 25 10:11:29.894063 gepvm systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
May 25 10:11:29.906233 gepvm systemd[1]: Starting Networking Setup...
May 25 10:11:29.912254 gepvm systemd[1]: Finished Apply Kernel Variables.
May 25 10:11:29.920282 gepvm systemd[1]: Finished resolvconf update.
May 25 10:11:29.925377 gepvm systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
May 25 10:11:29.933016 gepvm systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 25 10:11:29.953519 gepvm systemd[1]: Finished Networking Setup.
May 25 10:11:29.984800 gepvm systemd-oomd[7783]: No swap; memory pressure usage will be degraded
May 25 10:11:29.985982 gepvm systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
May 25 10:11:29.994032 gepvm systemd-timesyncd[7786]: The system is configured to read the RTC time in the local time zone. This mode cannot be fully supported. All system time to RTC up>
May 25 10:11:29.994368 gepvm systemd-timesyncd[7786]: Disabling NSCD because DNSSEC validation is turned off
May 25 10:11:29.995293 gepvm systemd[1]: Started Network Time Synchronization.
May 25 10:11:30.029742 gepvm systemd-timesyncd[7786]: Contacted time server 195.111.92.55:123 (0.nixos.pool.ntp.org).
May 25 10:11:30.029858 gepvm systemd-timesyncd[7786]: Initial clock synchronization to Sun 2025-05-25 10:11:30.033387 CEST.
May 25 10:11:30.029858 gepvm systemd-timesyncd[7786]: Initial clock synchronization to Sun 2025-05-25 10:11:30.033387 CEST.
May 25 10:11:30.034151 gepvm systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
May 25 10:11:30.034518 gepvm systemd[1]: Finished Create SUID/SGID Wrappers.
May 25 10:11:31.471526 gepvm 9jp02i4p4lrxz51sxiyhz71shr9vb6bc-mount-pstore.sh[7715]: Persistent Storage backend was not registered in time.
May 25 10:11:31.475801 gepvm systemd[1]: Finished mount-pstore.service.
May 25 10:11:31.477931 gepvm systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
May 25 10:11:31.485445 gepvm systemd[1]: Starting Network Manager...
May 25 10:11:31.491803 gepvm systemd[1]: Starting Kernel Auditing...
May 25 10:11:31.498145 gepvm systemd[1]: Starting Glance feed dashboard server...
May 25 10:11:31.501581 gepvm systemd[1]: Starting Home Manager environment for gep...
May 25 10:11:31.513612 gepvm systemd[1]: Starting Logrotate configuration check...
May 25 10:11:31.515812 gepvm systemd[1]: Starting Name Service Cache Daemon (nsncd)...
May 25 10:11:31.518241 gepvm systemd[1]: Started Run the QEMU Guest Agent.
May 25 10:11:31.521542 gepvm systemd[1]: Starting spice-vdagent daemon...
May 25 10:11:31.527300 gepvm c341wfmk7r827k691yp5ynjnv5014xqf-audit-disable[7895]: No rules
May 25 10:11:31.533212 gepvm systemd[1]: Finished Kernel Auditing.
May 25 10:11:31.537007 gepvm logrotate[7888]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what >
May 25 10:11:31.537007 gepvm logrotate[7888]: reading config file /nix/store/l0lr4ndm17v9p5aq0w23a36xpm049zwr-logrotate.conf
May 25 10:11:31.539604 gepvm logrotate[7888]: note: 'monthly' overrides previously specified 'weekly'
May 25 10:11:31.539604 gepvm logrotate[7888]: Reading state from file: /var/lib/logrotate.status
May 25 10:11:31.539604 gepvm logrotate[7888]: Allocating hash table for state file, size 64 entries
May 25 10:11:31.539604 gepvm logrotate[7888]: Creating new state
May 25 10:11:31.539604 gepvm logrotate[7888]: Creating new state
May 25 10:11:31.539604 gepvm logrotate[7888]: Handling 2 logs
May 25 10:11:31.539604 gepvm logrotate[7888]: rotating pattern: "/var/log/btmp" monthly empty log files are not rotated, only log files >= 1048576 bytes are rotated, (1 rotations), old l>
May 25 10:11:31.539604 gepvm logrotate[7888]: considering log /var/log/btmp
May 25 10:11:31.539604 gepvm logrotate[7888]:   Now: 2025-05-25 10:11
May 25 10:11:31.539604 gepvm logrotate[7888]:   Last rotated at 2024-01-12 21:00
May 25 10:11:31.539604 gepvm logrotate[7888]:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
May 25 10:11:31.539604 gepvm logrotate[7888]: rotating pattern: "/var/log/wtmp" monthly empty log files are not rotated, only log files >= 1048576 bytes are rotated, (1 rotations), old l>
May 25 10:11:31.539604 gepvm logrotate[7888]: considering log /var/log/wtmp
May 25 10:11:31.539604 gepvm logrotate[7888]:   Now: 2025-05-25 10:11
May 25 10:11:31.539604 gepvm logrotate[7888]:   Last rotated at 2024-01-12 21:00
May 25 10:11:31.539604 gepvm logrotate[7888]:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
May 25 10:11:31.540717 gepvm systemd[1]: Finished Logrotate configuration check.
May 25 10:11:31.541156 gepvm rv53hcsa0v4r61wi4wvgc9qf4asj9165-glance-start-pre[7906]: install: invalid user 'glance'
May 25 10:11:31.543474 gepvm systemd[1]: glance.service: Control process exited, code=exited, status=1/FAILURE
May 25 10:11:31.543676 gepvm systemd[1]: glance.service: Failed with result 'exit-code'.
May 25 10:11:31.545377 gepvm nsncd[7889]: May 25 08:11:31.545 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/sock>
May 25 10:11:31.545265 gepvm systemd[1]: Failed to start Glance feed dashboard server.
May 25 10:11:31.548892 gepvm systemd[1]: Started Name Service Cache Daemon (nsncd).
May 25 10:11:31.551333 gepvm hm-activate-gep[7885]: Starting Home Manager activation
May 25 10:11:31.550818 gepvm systemd[1]: Reached target Host and Network Name Lookups.
May 25 10:11:31.686127 gepvm nix-daemon[7670]: accepted connection from pid 7920, user gep (trusted)
May 25 10:11:31.686127 gepvm nix-daemon[7670]: accepted connection from pid 7947, user gep (trusted)
May 25 10:11:31.566642 gepvm dbus-daemon[700]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.10>
May 25 10:11:31.550942 gepvm systemd[1]: Reached target User and Group Name Lookups.
May 25 10:11:31.640556 gepvm dbus-daemon[700]: [system] Successfully activated service 'org.freedesktop.hostname1'
May 25 10:11:31.554317 gepvm systemd[1]: Starting Accounts Service...
May 25 10:11:31.665452 gepvm accounts-daemon[7925]: started daemon version 23.13.9
May 25 10:11:31.574251 gepvm systemd[1]: Starting Hostname Service...
May 25 10:11:31.670337 gepvm dbus-daemon[700]: [system] Activating via systemd: service name='org.freedesktop.resolve1' unit='dbus-org.freedesktop.resolve1.service' requested by ':1.104'>
May 25 10:11:31.579025 gepvm systemd-timesyncd[7786]: Contacted time server 195.111.92.55:123 (0.nixos.pool.ntp.org).
May 25 10:11:31.671679 gepvm dbus-daemon[700]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not fou>
May 25 10:11:31.585678 gepvm systemd[1]: Started spice-vdagent daemon.
May 25 10:11:31.592781 gepvm systemd-timesyncd[7786]: Contacted time server 195.111.92.55:123 (0.nixos.pool.ntp.org).
May 25 10:11:31.600143 gepvm systemd-timesyncd[7786]: Contacted time server 195.111.92.55:123 (0.nixos.pool.ntp.org).
May 25 10:11:31.639564 gepvm systemd[1]: Started Hostname Service.
May 25 10:11:31.665692 gepvm systemd[1]: Started Network Manager.
May 25 10:11:31.670835 gepvm systemd[1]: Started Accounts Service.
May 25 10:11:31.691122 gepvm hm-activate-gep[7885]: Activating checkFilesChanged
May 25 10:11:31.694458 gepvm hm-activate-gep[7885]: Activating checkLinkTargets
May 25 10:11:31.785203 gepvm hm-activate-gep[7885]: Activating writeBoundary
May 25 10:11:31.786752 gepvm hm-activate-gep[7885]: Creating new profile generation
May 25 10:11:31.816320 gepvm nix-daemon[7670]: accepted connection from pid 8011, user gep (trusted)
May 25 10:11:31.827649 gepvm hm-activate-gep[7885]: Activating installPackages
May 25 10:11:31.854473 gepvm hm-activate-gep[8018]: replacing old 'home-manager-path'
May 25 10:11:31.854473 gepvm hm-activate-gep[8018]: installing 'home-manager-path'
May 25 10:11:31.856018 gepvm nix-daemon[7670]: accepted connection from pid 8018, user gep (trusted)
May 25 10:11:31.868238 gepvm hm-activate-gep[7885]: Activating dconfSettings
May 25 10:11:31.884833 gepvm hm-activate-gep[7885]: Activating linkGeneration
May 25 10:11:31.886511 gepvm hm-activate-gep[7885]: Cleaning up orphan links from /home/gep
May 25 10:11:31.902594 gepvm hm-activate-gep[7885]: Creating home file links in /home/gep
May 25 10:11:31.931416 gepvm dbus-daemon[1629]: [session uid=1000 pid=1629] Reloaded configuration
May 25 10:11:31.933146 gepvm dbus-daemon[1629]: [session uid=1000 pid=1629] Reloaded configuration
May 25 10:11:32.107401 gepvm hm-activate-gep[7885]: Activating onFilesChange
May 25 10:11:32.125752 gepvm hm-activate-gep[7885]: Activating reloadSystemd
May 25 10:11:32.154115 gepvm hm-activate-gep[8153]: Stopping units: ssh-agent.service
May 25 10:11:32.155403 gepvm ssh-agent[7178]: exiting on signal 15
May 25 10:11:32.155494 gepvm systemd[1294]: Stopping SSH authentication agent...
May 25 10:11:32.156388 gepvm systemd[1294]: ssh-agent.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
May 25 10:11:32.156531 gepvm systemd[1294]: ssh-agent.service: Failed with result 'exit-code'.
May 25 10:11:32.156861 gepvm systemd[1294]: Stopped SSH authentication agent.
May 25 10:11:32.158587 gepvm systemd[1294]: Reload requested from client PID 8153 ('sd-switch')...
May 25 10:11:32.158645 gepvm systemd[1294]: Reloading...
May 25 10:11:32.258110 gepvm systemd[1294]: Reloading finished in 99 ms.
May 25 10:11:32.268855 gepvm hm-activate-gep[8153]: Starting units: ssh-agent.service
May 25 10:11:32.270856 gepvm systemd[1294]: Started SSH authentication agent.
May 25 10:11:32.276251 gepvm hm-activate-gep[7885]: Activating xfconfSettings
May 25 10:11:32.291683 gepvm ssh-agent[8164]: SSH_AUTH_SOCK=/run/user/1000/ssh-agent; export SSH_AUTH_SOCK;
May 25 10:11:32.291683 gepvm ssh-agent[8164]: echo Agent pid 8164;
May 25 10:11:32.394911 gepvm nix-daemon[7670]: accepted connection from pid 8217, user gep (trusted)
May 25 10:11:32.405435 gepvm systemd[1]: home-manager-gep.service: Deactivated successfully.
May 25 10:11:32.405755 gepvm systemd[1]: Finished Home Manager environment for gep.
May 25 10:11:32.675021 gepvm nixos[7320]: switching to system configuration /nix/store/9308k3d02np69g10zjpvldmfnzagzlxc-nixos-system-gepvm-25.11.20250523.063f43f failed (status 4)
May 25 10:11:32.676751 gepvm sudo[7317]: pam_unix(sudo:session): session closed for user root
May 25 10:11:41.841572 gepvm systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
```
