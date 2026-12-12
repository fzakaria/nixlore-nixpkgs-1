From: "MrStickyPiston" <MrStickyPiston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: system crashes after suspend when monitor is disabled
Date: Sat, 12 Dec 2026 16:53:11 +0000
Message-ID: <601425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601425
X-GitHub-Login: MrStickyPiston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When a system using the proprietary (including open proprietary) drivers is resumed from suspend the system will freeze if the monitor connected before suspend is not enabled the moment the computer resumes. Even non-display related services will not work, like SSH.
This issue does not apply to nouveau drivers.

Note that this issue is different from https://github.com/NixOS/nixpkgs/issues/588180 as that issue describes the system always failing, not specifically due to the monitor not being enabled yet.

### Steps to reproduce

1. Enable the nvidia module, with either the open or the standard drivers.
2. `systemctl suspend`
3. Turn of your monitor
4. Wake the system up
5. Turn on the monitor
6. System does not respond in any way

### Expected behaviour

I would expect the system to resume properly after suspend.

### Screenshots

_No response_

### Relevant log output
```console
dec 05 17:14:22 NixDesktop systemd-logind[971]: suspend requested from client PID 93455 ('systemctl') (unit user@1000.service)...
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Demoting known real-time threads.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 91439 of process 91085.
dec 05 17:14:22 NixDesktop kdeconnectd[1997]: Avahi: already not announcing
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 19876 of process 7186.
dec 05 17:14:22 NixDesktop systemd-logind[971]: The system will suspend now!
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 3670 of process 3033.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 3178 of process 3033.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 2115 of process 2111.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 2111 of process 2111.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 2107 of process 2076.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 2101 of process 2076.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 2076 of process 2076.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 2078 of process 2075.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Successfully demoted thread 2075 of process 2075.
dec 05 17:14:22 NixDesktop rtkit-daemon[1611]: Demoted 11 threads.
dec 05 17:14:22 NixDesktop swayidle[93458]: 92957 92956
dec 05 17:14:22 NixDesktop systemd[1]: Starting Restart system OpenVPN connections when returning from sleep...
dec 05 17:14:22 NixDesktop systemd[1]: Starting Sleep Actions...
dec 05 17:14:22 NixDesktop systemd[1]: Finished Sleep Actions.
dec 05 17:14:22 NixDesktop systemd[1]: Reached target Sleep.
dec 05 17:14:22 NixDesktop systemd[1]: Starting System Suspend...
dec 05 17:14:22 NixDesktop systemd[1]: openvpn-restart.service: Deactivated successfully.
dec 05 17:14:22 NixDesktop systemd[1]: Finished Restart system OpenVPN connections when returning from sleep.
dec 05 17:14:22 NixDesktop systemd[1]: user-175.slice: Unit now frozen-by-parent.
dec 05 17:14:23 NixDesktop systemd[1]: user@1000.service: Unit now frozen-by-parent.
dec 05 17:15:22 NixDesktop systemd-sleep[93462]: Failed to freeze unit 'user.slice': Connection timed out
dec 05 17:15:22 NixDesktop systemd-sleep[93462]: Performing sleep operation 'suspend'...
dec 05 17:15:22 NixDesktop kernel: PM: suspend entry (deep)
dec 05 17:15:22 NixDesktop kernel: Filesystems sync: 0.009 seconds
dec 05 17:16:56 NixDesktop kernel: INFO: task sway:1935 blocked for more than 122 seconds.
dec 05 17:16:56 NixDesktop kernel:       Tainted: G           OE       6.18.66 #1-NixOS
dec 05 17:16:56 NixDesktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
dec 05 17:16:56 NixDesktop kernel: task:sway            state:D stack:0     pid:1935  tgid:1935  ppid:1898   task_flags:0x400100 flags:0x00080003
dec 05 17:16:56 NixDesktop kernel: Call Trace:
dec 05 17:16:56 NixDesktop kernel:  <TASK>
dec 05 17:16:56 NixDesktop kernel:  __schedule+0x3e7/0x1350
dec 05 17:16:56 NixDesktop kernel:  ? filp_flush+0x58/0x80
dec 05 17:16:56 NixDesktop kernel:  schedule+0x27/0xa0
dec 05 17:16:56 NixDesktop kernel:  schedule_timeout+0xdc/0x120
dec 05 17:16:56 NixDesktop kernel:  __down_common+0xeb/0x2c0
dec 05 17:16:56 NixDesktop kernel:  ? __pfx_drm_mode_closefb_ioctl+0x10/0x10
dec 05 17:16:56 NixDesktop kernel:  down+0x53/0x70
dec 05 17:16:56 NixDesktop kernel:  nvkms_ioctl_from_kapi+0x58/0xe0 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  DestroySurface+0x54/0x70 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  nv_drm_framebuffer_destroy+0x43/0x50 [nvidia_drm]
dec 05 17:16:56 NixDesktop kernel:  drm_mode_closefb_ioctl+0x6f/0x90
dec 05 17:16:56 NixDesktop kernel:  drm_ioctl_kernel+0xae/0x100
dec 05 17:16:56 NixDesktop kernel:  drm_ioctl+0x2b9/0x5a0
dec 05 17:16:56 NixDesktop kernel:  ? __pfx_drm_mode_closefb_ioctl+0x10/0x10
dec 05 17:16:56 NixDesktop kernel:  __x64_sys_ioctl+0xb9/0x100
dec 05 17:16:56 NixDesktop kernel:  do_syscall_64+0xd6/0x7f0
dec 05 17:16:56 NixDesktop kernel:  ? __x64_sys_fcntl+0xc1/0x120
dec 05 17:16:56 NixDesktop kernel:  ? do_syscall_64+0x110/0x7f0
dec 05 17:16:56 NixDesktop kernel:  ? fpregs_restore_userregs+0x5d/0x100
dec 05 17:16:56 NixDesktop kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
dec 05 17:16:56 NixDesktop kernel: RIP: 0033:0x76f2d0d26bdd
dec 05 17:16:56 NixDesktop kernel: RSP: 002b:00007fff67b39680 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
dec 05 17:16:56 NixDesktop kernel: RAX: ffffffffffffffda RBX: 0000588075555780 RCX: 000076f2d0d26bdd
dec 05 17:16:56 NixDesktop kernel: RDX: 00007fff67b39710 RSI: 00000000c00864d0 RDI: 000000000000000c
dec 05 17:16:56 NixDesktop kernel: RBP: 00007fff67b396d0 R08: 0000000000000000 R09: 0000000000000000
dec 05 17:16:56 NixDesktop kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 00007fff67b39710
dec 05 17:16:56 NixDesktop kernel: R13: 00000000c00864d0 R14: 000000000000000c R15: 00007fff67b399b0
dec 05 17:16:56 NixDesktop kernel:  </TASK>
dec 05 17:16:56 NixDesktop kernel: INFO: task sway:1935 blocked on a semaphore likely last held by task nvidia-modeset/:813
dec 05 17:16:56 NixDesktop kernel: task:nvidia-modeset/ state:R  running task     stack:0     pid:813   tgid:813   ppid:2      task_flags:0x208040 flags:0x00080000
dec 05 17:16:56 NixDesktop kernel: Call Trace:
dec 05 17:16:56 NixDesktop kernel:  <TASK>
dec 05 17:16:56 NixDesktop kernel:  ? sysvec_apic_timer_interrupt+0xe/0x80
dec 05 17:16:56 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _regRead.isra.0+0xc9/0x170 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? crashcatEngineLoadWayfinder_IMPL+0x2d/0x90 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? msgqRxGetReadAvailable+0x33/0x80 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? msgqRxGetReadBuffer+0x54/0x70 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? kgspHealthCheck_TU102+0x15e/0x420 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _kgspRpcDrainEvents+0xcf/0x1f00 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? threadStateGetCurrentUnchecked.part.0+0xe5/0x220 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? os_get_monotonic_time_ns+0x3a/0xa0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _checkTimeout+0x125/0x330 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? kdispApplyAggressiveVblankHandlingWar_IMPL+0x3f/0x130 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x16e/0x770 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x39b/0x770 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _issueRpcAndWait+0x281/0x9a0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? FinnRmApiGetSerializedSize+0x3c/0xd0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? rpcRmApiControl_GSP+0x24f/0xb80 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _tlsThreadEntryGet+0x82/0x90 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? rmresControl_Prologue_IMPL+0xd7/0x220 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? dispapiControl_Prologue_IMPL+0x53/0x115 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? resControl_IMPL+0xe0/0x1c0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? dispapiControl_IMPL+0x137/0x1a0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? serverControl+0x4d4/0x5e0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _rmapiRmControl+0x79a/0xa20 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? rmapiControlWithSecInfo+0x85/0x190 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? rmapiControlWithSecInfoTls+0x76/0xe0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _nv04ControlWithSecInfo.constprop.0+0x8c/0xa0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? update_load_avg+0x7b/0x730
dec 05 17:16:56 NixDesktop kernel:  ? update_curr+0x13d/0x160
dec 05 17:16:56 NixDesktop kernel:  ? sched_balance_newidle+0x118/0x520
dec 05 17:16:56 NixDesktop kernel:  ? psi_group_change+0x11f/0x2f0
dec 05 17:16:56 NixDesktop kernel:  ? Nv04ControlKernel+0x6f/0x80 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? nvkms_call_rm+0x4c/0x80 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? _ZN11DisplayPort9EvoAuxBus11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x12c/0x410 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? _ZL11sstReadEdidPN11DisplayPort6AuxBusERNS_4EdidEjPNS_5TimerEb+0x346/0x4a0 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? hrtimers_cpu_dying+0x80/0x160
dec 05 17:16:56 NixDesktop kernel:  ? _ZN11DisplayPort11EdidReadSSTERNS_4EdidEPNS_6AuxBusEPNS_5TimerEbbPNS_8MainLinkE+0x19e/0x340 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl25notifyLongPulseHotplugSSTEv+0x5fc/0xf80 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? __slab_free+0x110/0x360
dec 05 17:16:56 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl23notifyLongPulseInternalEb+0x888/0xd20 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:16:56 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl15notifyLongPulseEb+0x28a/0x420 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? nvHandleHotplugEventDeferredWork+0x2ad/0x370 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? nvKmsKapiHandleEventQueueChange+0x9b/0x150 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? __pfx__main_loop+0x10/0x10 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? nvkms_kthread_q_callback+0xe6/0x170 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? _main_loop+0x11a/0x180 [nvidia_modeset]
dec 05 17:16:56 NixDesktop kernel:  ? kthread+0xfd/0x250
dec 05 17:16:56 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:16:56 NixDesktop kernel:  ? ret_from_fork+0x22c/0x260
dec 05 17:16:56 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:16:56 NixDesktop kernel:  ? ret_from_fork_asm+0x1a/0x30
dec 05 17:16:56 NixDesktop kernel:  </TASK>
dec 05 17:18:22 NixDesktop systemd[1]: systemd-logind.service: Watchdog timeout (limit 3min)!
dec 05 17:18:22 NixDesktop systemd[1]: systemd-logind.service: Killing process 971 (systemd-logind) with signal SIGABRT.
dec 05 17:18:59 NixDesktop kernel: INFO: task systemd-logind:971 blocked for more than 122 seconds.
dec 05 17:18:59 NixDesktop kernel:       Tainted: G           OE       6.18.66 #1-NixOS
dec 05 17:18:59 NixDesktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
dec 05 17:18:59 NixDesktop kernel: task:systemd-logind  state:D stack:0     pid:971   tgid:971   ppid:1      task_flags:0x400100 flags:0x00080003
dec 05 17:18:59 NixDesktop kernel: Call Trace:
dec 05 17:18:59 NixDesktop kernel:  <TASK>
dec 05 17:18:59 NixDesktop kernel:  __schedule+0x3e7/0x1350
dec 05 17:18:59 NixDesktop kernel:  schedule+0x27/0xa0
dec 05 17:18:59 NixDesktop kernel:  schedule_timeout+0xdc/0x120
dec 05 17:18:59 NixDesktop kernel:  __down_common+0xeb/0x2c0
dec 05 17:18:59 NixDesktop kernel:  down+0x53/0x70
dec 05 17:18:59 NixDesktop kernel:  nvkms_ioctl_from_kapi_try_pmlock+0x4a/0xa0 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ApplyModeSetConfig+0xbe6/0xea0 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  nv_drm_atomic_apply_modeset_config+0x82d/0x900 [nvidia_drm]
dec 05 17:18:59 NixDesktop kernel:  ? nv_drm_plane_atomic_check+0xe9/0x450 [nvidia_drm]
dec 05 17:18:59 NixDesktop kernel:  drm_atomic_check_only+0x5c4/0x9f0
dec 05 17:18:59 NixDesktop kernel:  drm_atomic_commit+0x71/0xe0
dec 05 17:18:59 NixDesktop kernel:  ? __pfx___drm_printfn_info+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  drm_client_modeset_commit_atomic+0x25f/0x2d0
dec 05 17:18:59 NixDesktop kernel:  drm_client_modeset_commit_locked+0x5a/0x170
dec 05 17:18:59 NixDesktop kernel:  __drm_fb_helper_restore_fbdev_mode_unlocked.part.0+0x30/0xa0
dec 05 17:18:59 NixDesktop kernel:  drm_fb_helper_set_par+0x55/0x70
dec 05 17:18:59 NixDesktop kernel:  fb_set_var+0x2cf/0x5e0
dec 05 17:18:59 NixDesktop kernel:  ? ___sys_sendmsg+0x109/0x140
dec 05 17:18:59 NixDesktop kernel:  fbcon_blank+0x164/0x320
dec 05 17:18:59 NixDesktop kernel:  ? ttwu_do_activate+0x8b/0x220
dec 05 17:18:59 NixDesktop kernel:  do_unblank_screen+0xcb/0x1c0
dec 05 17:18:59 NixDesktop kernel:  complete_change_console+0x54/0x120
dec 05 17:18:59 NixDesktop kernel:  vt_ioctl+0xead/0x14c0
dec 05 17:18:59 NixDesktop kernel:  ? __x64_sys_ioctl+0xb9/0x100
dec 05 17:18:59 NixDesktop kernel:  tty_ioctl+0xe4/0xae0
dec 05 17:18:59 NixDesktop kernel:  __x64_sys_ioctl+0xb9/0x100
dec 05 17:18:59 NixDesktop kernel:  do_syscall_64+0xd6/0x7f0
dec 05 17:18:59 NixDesktop kernel:  ? __do_sys_geteuid+0x27/0x30
dec 05 17:18:59 NixDesktop kernel:  ? do_syscall_64+0x110/0x7f0
dec 05 17:18:59 NixDesktop kernel:  ? __irq_exit_rcu+0x4c/0xf0
dec 05 17:18:59 NixDesktop kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
dec 05 17:18:59 NixDesktop kernel: RIP: 0033:0x7eea5bd26bdd
dec 05 17:18:59 NixDesktop kernel: RSP: 002b:00007ffdbb244900 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
dec 05 17:18:59 NixDesktop kernel: RAX: ffffffffffffffda RBX: 0000000000000024 RCX: 00007eea5bd26bdd
dec 05 17:18:59 NixDesktop kernel: RDX: 0000000000000001 RSI: 0000000000005605 RDI: 0000000000000024
dec 05 17:18:59 NixDesktop kernel: RBP: 00007ffdbb244950 R08: 0000000000000000 R09: 0000000000000000
dec 05 17:18:59 NixDesktop kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 00006401ba0d1470
dec 05 17:18:59 NixDesktop kernel: R13: 0000000000000006 R14: 0000000000000000 R15: 0000000000000000
dec 05 17:18:59 NixDesktop kernel:  </TASK>
dec 05 17:18:59 NixDesktop kernel: INFO: task systemd-logind:971 blocked on a semaphore likely last held by task nvidia-modeset/:813
dec 05 17:18:59 NixDesktop kernel: task:nvidia-modeset/ state:R  running task     stack:0     pid:813   tgid:813   ppid:2      task_flags:0x208040 flags:0x00080020
dec 05 17:18:59 NixDesktop kernel: Call Trace:
dec 05 17:18:59 NixDesktop kernel:  <TASK>
dec 05 17:18:59 NixDesktop kernel:  ? __schedule+0x3ef/0x1350
dec 05 17:18:59 NixDesktop kernel:  ? sysvec_apic_timer_interrupt+0xe/0x80
dec 05 17:18:59 NixDesktop kernel:  ? sysvec_apic_timer_interrupt+0xe/0x80
dec 05 17:18:59 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _regRead.isra.0+0xc9/0x170 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? crashcatEngineLoadWayfinder_IMPL+0x2d/0x90 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? msgqRxGetReadAvailable+0x33/0x80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? crashcatEngineGetNextCrashReport_IMPL+0x58/0x70 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? kgspHealthCheck_TU102+0x15e/0x420 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _kgspRpcDrainEvents+0x6a/0x1f00 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? intrIsVectorPending_TU102+0x1e/0x30 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? intrGetPendingLowLatencyHwDisplayIntr_TU102+0x66/0xc0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _checkTimeout+0x125/0x330 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x16e/0x770 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x142/0x770 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _issueRpcAndWait+0x281/0x9a0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? FinnRmApiGetSerializedSize+0x3c/0xd0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rpcRmApiControl_GSP+0x24f/0xb80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _tlsThreadEntryGet+0x82/0x90 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rmresControl_Prologue_IMPL+0xd7/0x220 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? dispapiControl_Prologue_IMPL+0x53/0x115 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? resControl_IMPL+0xe0/0x1c0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? dispapiControl_IMPL+0x137/0x1a0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? serverControl+0x4d4/0x5e0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _rmapiRmControl+0x79a/0xa20 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rmapiControlWithSecInfo+0x85/0x190 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rmapiControlWithSecInfoTls+0x76/0xe0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _nv04ControlWithSecInfo.constprop.0+0x8c/0xa0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? raw_spin_rq_lock_nested+0x22/0xa0
dec 05 17:18:59 NixDesktop kernel:  ? sched_balance_newidle+0x3ae/0x520
dec 05 17:18:59 NixDesktop kernel:  ? psi_group_change+0x11f/0x2f0
dec 05 17:18:59 NixDesktop kernel:  ? Nv04ControlKernel+0x6f/0x80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? nvkms_call_rm+0x4c/0x80 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort9EvoAuxBus11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x12c/0x410 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _ZL11sstReadEdidPN11DisplayPort6AuxBusERNS_4EdidEjPNS_5TimerEb+0x346/0x4a0 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? hrtimers_cpu_dying+0x80/0x160
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort11EdidReadSSTERNS_4EdidEPNS_6AuxBusEPNS_5TimerEbbPNS_8MainLinkE+0x19e/0x340 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl25notifyLongPulseHotplugSSTEv+0x5fc/0xf80 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? __slab_free+0x110/0x360
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl23notifyLongPulseInternalEb+0x888/0xd20 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl15notifyLongPulseEb+0x28a/0x420 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvHandleHotplugEventDeferredWork+0x2ad/0x370 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvKmsKapiHandleEventQueueChange+0x9b/0x150 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? __pfx__main_loop+0x10/0x10 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvkms_kthread_q_callback+0xe6/0x170 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _main_loop+0x11a/0x180 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? kthread+0xfd/0x250
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  ? ret_from_fork+0x22c/0x260
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  ? ret_from_fork_asm+0x1a/0x30
dec 05 17:18:59 NixDesktop kernel:  </TASK>
dec 05 17:18:59 NixDesktop kernel: INFO: task sway:1935 blocked for more than 245 seconds.
dec 05 17:18:59 NixDesktop kernel:       Tainted: G           OE       6.18.66 #1-NixOS
dec 05 17:18:59 NixDesktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
dec 05 17:18:59 NixDesktop kernel: task:sway            state:D stack:0     pid:1935  tgid:1935  ppid:1898   task_flags:0x400100 flags:0x00080003
dec 05 17:18:59 NixDesktop kernel: Call Trace:
dec 05 17:18:59 NixDesktop kernel:  <TASK>
dec 05 17:18:59 NixDesktop kernel:  __schedule+0x3e7/0x1350
dec 05 17:18:59 NixDesktop kernel:  ? filp_flush+0x58/0x80
dec 05 17:18:59 NixDesktop kernel:  schedule+0x27/0xa0
dec 05 17:18:59 NixDesktop kernel:  schedule_timeout+0xdc/0x120
dec 05 17:18:59 NixDesktop kernel:  __down_common+0xeb/0x2c0
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_drm_mode_closefb_ioctl+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  down+0x53/0x70
dec 05 17:18:59 NixDesktop kernel:  nvkms_ioctl_from_kapi+0x58/0xe0 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  DestroySurface+0x54/0x70 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  nv_drm_framebuffer_destroy+0x43/0x50 [nvidia_drm]
dec 05 17:18:59 NixDesktop kernel:  drm_mode_closefb_ioctl+0x6f/0x90
dec 05 17:18:59 NixDesktop kernel:  drm_ioctl_kernel+0xae/0x100
dec 05 17:18:59 NixDesktop kernel:  drm_ioctl+0x2b9/0x5a0
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_drm_mode_closefb_ioctl+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  __x64_sys_ioctl+0xb9/0x100
dec 05 17:18:59 NixDesktop kernel:  do_syscall_64+0xd6/0x7f0
dec 05 17:18:59 NixDesktop kernel:  ? __x64_sys_fcntl+0xc1/0x120
dec 05 17:18:59 NixDesktop kernel:  ? do_syscall_64+0x110/0x7f0
dec 05 17:18:59 NixDesktop kernel:  ? fpregs_restore_userregs+0x5d/0x100
dec 05 17:18:59 NixDesktop kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
dec 05 17:18:59 NixDesktop kernel: RIP: 0033:0x76f2d0d26bdd
dec 05 17:18:59 NixDesktop kernel: RSP: 002b:00007fff67b39680 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
dec 05 17:18:59 NixDesktop kernel: RAX: ffffffffffffffda RBX: 0000588075555780 RCX: 000076f2d0d26bdd
dec 05 17:18:59 NixDesktop kernel: RDX: 00007fff67b39710 RSI: 00000000c00864d0 RDI: 000000000000000c
dec 05 17:18:59 NixDesktop kernel: RBP: 00007fff67b396d0 R08: 0000000000000000 R09: 0000000000000000
dec 05 17:18:59 NixDesktop kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 00007fff67b39710
dec 05 17:18:59 NixDesktop kernel: R13: 00000000c00864d0 R14: 000000000000000c R15: 00007fff67b399b0
dec 05 17:18:59 NixDesktop kernel:  </TASK>
dec 05 17:18:59 NixDesktop kernel: INFO: task sway:1935 blocked on a semaphore likely last held by task nvidia-modeset/:813
dec 05 17:18:59 NixDesktop kernel: task:nvidia-modeset/ state:R  running task     stack:0     pid:813   tgid:813   ppid:2      task_flags:0x208040 flags:0x00080000
dec 05 17:18:59 NixDesktop kernel: Call Trace:
dec 05 17:18:59 NixDesktop kernel:  <TASK>
dec 05 17:18:59 NixDesktop kernel:  ? __schedule+0x3ef/0x1350
dec 05 17:18:59 NixDesktop kernel:  ? sysvec_apic_timer_interrupt+0xe/0x80
dec 05 17:18:59 NixDesktop kernel:  ? sysvec_apic_timer_interrupt+0xe/0x80
dec 05 17:18:59 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _regRead.isra.0+0xc9/0x170 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? crashcatEngineLoadWayfinder_IMPL+0x2d/0x90 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? msgqRxGetReadAvailable+0x33/0x80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? msgqRxGetReadBuffer+0x54/0x70 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? kgspHealthCheck_TU102+0x15e/0x420 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _kgspRpcDrainEvents+0xcf/0x1f00 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? threadStateGetCurrentUnchecked.part.0+0xe5/0x220 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? os_get_monotonic_time_ns+0x3a/0xa0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? intrGetPendingLowLatencyHwDisplayIntr_TU102+0x66/0xc0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? kdispApplyAggressiveVblankHandlingWar_IMPL+0x3f/0x130 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x16e/0x770 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x142/0x770 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _issueRpcAndWait+0x281/0x9a0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? FinnRmApiGetSerializedSize+0x3c/0xd0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rpcRmApiControl_GSP+0x24f/0xb80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _tlsThreadEntryGet+0x82/0x90 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rmresControl_Prologue_IMPL+0xd7/0x220 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? dispapiControl_Prologue_IMPL+0x53/0x115 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? resControl_IMPL+0xe0/0x1c0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? dispapiControl_IMPL+0x137/0x1a0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? serverControl+0x4d4/0x5e0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _rmapiRmControl+0x79a/0xa20 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rmapiControlWithSecInfo+0x85/0x190 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? rmapiControlWithSecInfoTls+0x76/0xe0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _nv04ControlWithSecInfo.constprop.0+0x8c/0xa0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? raw_spin_rq_lock_nested+0x22/0xa0
dec 05 17:18:59 NixDesktop kernel:  ? sched_balance_newidle+0x3ae/0x520
dec 05 17:18:59 NixDesktop kernel:  ? psi_group_change+0x11f/0x2f0
dec 05 17:18:59 NixDesktop kernel:  ? Nv04ControlKernel+0x6f/0x80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? nvkms_call_rm+0x4c/0x80 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort9EvoAuxBus11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x12c/0x410 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _ZL11sstReadEdidPN11DisplayPort6AuxBusERNS_4EdidEjPNS_5TimerEb+0x346/0x4a0 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? hrtimers_cpu_dying+0x80/0x160
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort11EdidReadSSTERNS_4EdidEPNS_6AuxBusEPNS_5TimerEbbPNS_8MainLinkE+0x19e/0x340 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl25notifyLongPulseHotplugSSTEv+0x5fc/0xf80 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? __slab_free+0x110/0x360
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl23notifyLongPulseInternalEb+0x888/0xd20 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:18:59 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl15notifyLongPulseEb+0x28a/0x420 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvHandleHotplugEventDeferredWork+0x2ad/0x370 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvKmsKapiHandleEventQueueChange+0x9b/0x150 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? __pfx__main_loop+0x10/0x10 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? nvkms_kthread_q_callback+0xe6/0x170 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? _main_loop+0x11a/0x180 [nvidia_modeset]
dec 05 17:18:59 NixDesktop kernel:  ? kthread+0xfd/0x250
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  ? ret_from_fork+0x22c/0x260
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  ? ret_from_fork_asm+0x1a/0x30
dec 05 17:18:59 NixDesktop kernel:  </TASK>
dec 05 17:18:59 NixDesktop kernel: INFO: task kworker/0:2:87947 blocked for more than 122 seconds.
dec 05 17:18:59 NixDesktop kernel:       Tainted: G           OE       6.18.66 #1-NixOS
dec 05 17:18:59 NixDesktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
dec 05 17:18:59 NixDesktop kernel: task:kworker/0:2     state:D stack:0     pid:87947 tgid:87947 ppid:2      task_flags:0x4208060 flags:0x00080000
dec 05 17:18:59 NixDesktop kernel: Workqueue: events console_callback
dec 05 17:18:59 NixDesktop kernel: Call Trace:
dec 05 17:18:59 NixDesktop kernel:  <TASK>
dec 05 17:18:59 NixDesktop kernel:  __schedule+0x3e7/0x1350
dec 05 17:18:59 NixDesktop kernel:  ? update_load_avg+0x7b/0x730
dec 05 17:18:59 NixDesktop kernel:  schedule+0x27/0xa0
dec 05 17:18:59 NixDesktop kernel:  schedule_timeout+0xdc/0x120
dec 05 17:18:59 NixDesktop kernel:  __down_common+0xeb/0x2c0
dec 05 17:18:59 NixDesktop kernel:  ? __schedule+0x3ef/0x1350
dec 05 17:18:59 NixDesktop kernel:  down+0x53/0x70
dec 05 17:18:59 NixDesktop kernel:  console_lock+0x2f/0x50
dec 05 17:18:59 NixDesktop kernel:  console_callback+0x21/0x190
dec 05 17:18:59 NixDesktop kernel:  process_one_work+0x196/0x360
dec 05 17:18:59 NixDesktop kernel:  worker_thread+0x15c/0x2c0
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_worker_thread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  kthread+0xfd/0x250
dec 05 17:18:59 NixDesktop kernel:  ? finish_task_switch.isra.0+0x96/0x310
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  ret_from_fork+0x22c/0x260
dec 05 17:18:59 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:18:59 NixDesktop kernel:  ret_from_fork_asm+0x1a/0x30
dec 05 17:18:59 NixDesktop kernel:  </TASK>
dec 05 17:18:59 NixDesktop kernel: INFO: task kworker/0:2:87947 blocked on a semaphore likely last held by task systemd-logind:971
dec 05 17:19:52 NixDesktop systemd[1]: systemd-logind.service: State 'stop-watchdog' timed out. Killing.
dec 05 17:19:52 NixDesktop systemd[1]: systemd-logind.service: Killing process 971 (systemd-logind) with signal SIGKILL.
dec 05 17:20:26 NixDesktop sshd-session[93471]: Connection from 192.168.2.9 port 59922 on 192.168.2.72 port 22 rdomain ""
dec 05 17:20:26 NixDesktop sshd-session[93471]: Accepted key ED25519 SHA256:aPRwutiAP/KhARqSQGztj7m8G8bEH4zj/4w9fwS6dg0 found at /etc/ssh/authorized_keys.d/sticky:1
dec 05 17:20:26 NixDesktop sshd-session[93471]: Postponed publickey for sticky from 192.168.2.9 port 59922 ssh2 [preauth]
dec 05 17:20:26 NixDesktop sshd-session[93471]: Accepted key ED25519 SHA256:aPRwutiAP/KhARqSQGztj7m8G8bEH4zj/4w9fwS6dg0 found at /etc/ssh/authorized_keys.d/sticky:1
dec 05 17:20:26 NixDesktop sshd-session[93471]: Accepted publickey for sticky from 192.168.2.9 port 59922 ssh2: ED25519 SHA256:aPRwutiAP/KhARqSQGztj7m8G8bEH4zj/4w9fwS6dg0
dec 05 17:20:26 NixDesktop sshd-session[93471]: pam_unix(sshd:session): session opened for user sticky(uid=1000) by (uid=0)
dec 05 17:21:02 NixDesktop kernel: INFO: task systemd-logind:971 blocked for more than 245 seconds.
dec 05 17:21:02 NixDesktop kernel:       Tainted: G           OE       6.18.66 #1-NixOS
dec 05 17:21:02 NixDesktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
dec 05 17:21:02 NixDesktop kernel: task:systemd-logind  state:D stack:0     pid:971   tgid:971   ppid:1      task_flags:0x400100 flags:0x00080003
dec 05 17:21:02 NixDesktop kernel: Call Trace:
dec 05 17:21:02 NixDesktop kernel:  <TASK>
dec 05 17:21:02 NixDesktop kernel:  __schedule+0x3e7/0x1350
dec 05 17:21:02 NixDesktop kernel:  schedule+0x27/0xa0
dec 05 17:21:02 NixDesktop kernel:  schedule_timeout+0xdc/0x120
dec 05 17:21:02 NixDesktop kernel:  __down_common+0xeb/0x2c0
dec 05 17:21:02 NixDesktop kernel:  down+0x53/0x70
dec 05 17:21:02 NixDesktop kernel:  nvkms_ioctl_from_kapi_try_pmlock+0x4a/0xa0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ApplyModeSetConfig+0xbe6/0xea0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  nv_drm_atomic_apply_modeset_config+0x82d/0x900 [nvidia_drm]
dec 05 17:21:02 NixDesktop kernel:  ? nv_drm_plane_atomic_check+0xe9/0x450 [nvidia_drm]
dec 05 17:21:02 NixDesktop kernel:  drm_atomic_check_only+0x5c4/0x9f0
dec 05 17:21:02 NixDesktop kernel:  drm_atomic_commit+0x71/0xe0
dec 05 17:21:02 NixDesktop kernel:  ? __pfx___drm_printfn_info+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  drm_client_modeset_commit_atomic+0x25f/0x2d0
dec 05 17:21:02 NixDesktop kernel:  drm_client_modeset_commit_locked+0x5a/0x170
dec 05 17:21:02 NixDesktop kernel:  __drm_fb_helper_restore_fbdev_mode_unlocked.part.0+0x30/0xa0
dec 05 17:21:02 NixDesktop kernel:  drm_fb_helper_set_par+0x55/0x70
dec 05 17:21:02 NixDesktop kernel:  fb_set_var+0x2cf/0x5e0
dec 05 17:21:02 NixDesktop kernel:  ? ___sys_sendmsg+0x109/0x140
dec 05 17:21:02 NixDesktop kernel:  fbcon_blank+0x164/0x320
dec 05 17:21:02 NixDesktop kernel:  ? ttwu_do_activate+0x8b/0x220
dec 05 17:21:02 NixDesktop kernel:  do_unblank_screen+0xcb/0x1c0
dec 05 17:21:02 NixDesktop kernel:  complete_change_console+0x54/0x120
dec 05 17:21:02 NixDesktop kernel:  vt_ioctl+0xead/0x14c0
dec 05 17:21:02 NixDesktop kernel:  ? __x64_sys_ioctl+0xb9/0x100
dec 05 17:21:02 NixDesktop kernel:  tty_ioctl+0xe4/0xae0
dec 05 17:21:02 NixDesktop kernel:  __x64_sys_ioctl+0xb9/0x100
dec 05 17:21:02 NixDesktop kernel:  do_syscall_64+0xd6/0x7f0
dec 05 17:21:02 NixDesktop kernel:  ? __do_sys_geteuid+0x27/0x30
dec 05 17:21:02 NixDesktop kernel:  ? do_syscall_64+0x110/0x7f0
dec 05 17:21:02 NixDesktop kernel:  ? __irq_exit_rcu+0x4c/0xf0
dec 05 17:21:02 NixDesktop kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
dec 05 17:21:02 NixDesktop kernel: RIP: 0033:0x7eea5bd26bdd
dec 05 17:21:02 NixDesktop kernel: RSP: 002b:00007ffdbb244900 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
dec 05 17:21:02 NixDesktop kernel: RAX: ffffffffffffffda RBX: 0000000000000024 RCX: 00007eea5bd26bdd
dec 05 17:21:02 NixDesktop kernel: RDX: 0000000000000001 RSI: 0000000000005605 RDI: 0000000000000024
dec 05 17:21:02 NixDesktop kernel: RBP: 00007ffdbb244950 R08: 0000000000000000 R09: 0000000000000000
dec 05 17:21:02 NixDesktop kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 00006401ba0d1470
dec 05 17:21:02 NixDesktop kernel: R13: 0000000000000006 R14: 0000000000000000 R15: 0000000000000000
dec 05 17:21:02 NixDesktop kernel:  </TASK>
dec 05 17:21:02 NixDesktop kernel: INFO: task systemd-logind:971 blocked on a semaphore likely last held by task nvidia-modeset/:813
dec 05 17:21:02 NixDesktop kernel: task:nvidia-modeset/ state:R  running task     stack:0     pid:813   tgid:813   ppid:2      task_flags:0x208040 flags:0x00080020
dec 05 17:21:02 NixDesktop kernel: Call Trace:
dec 05 17:21:02 NixDesktop kernel:  <TASK>
dec 05 17:21:02 NixDesktop kernel:  ? sysvec_apic_timer_interrupt+0xe/0x80
dec 05 17:21:02 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _regRead.isra.0+0xc9/0x170 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? msgqRxGetReadAvailable+0x33/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? crashcatEngineGetNextCrashReport_IMPL+0x58/0x70 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? GspMsgQueueReceiveStatus+0x62/0x4b0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _kgspRpcDrainEvents+0xcf/0x1f00 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? os_get_monotonic_time_ns+0x3a/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? intrGetPendingLowLatencyHwDisplayIntr_TU102+0x66/0xc0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _checkTimeout+0x125/0x330 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x39b/0x770 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _issueRpcAndWait+0x281/0x9a0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? FinnRmApiGetSerializedSize+0x3c/0xd0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rpcRmApiControl_GSP+0x24f/0xb80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _tlsThreadEntryGet+0x82/0x90 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rmresControl_Prologue_IMPL+0xd7/0x220 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? dispapiControl_Prologue_IMPL+0x53/0x115 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? resControl_IMPL+0xe0/0x1c0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? dispapiControl_IMPL+0x137/0x1a0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? serverControl+0x4d4/0x5e0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _rmapiRmControl+0x79a/0xa20 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rmapiControlWithSecInfo+0x85/0x190 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rmapiControlWithSecInfoTls+0x76/0xe0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _nv04ControlWithSecInfo.constprop.0+0x8c/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvDbg_vPrintf+0x60/0x280 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvDbg_Printf+0x30/0x40 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x6f/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_call_rm+0x4c/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort9EvoAuxBus11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x12c/0x410 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort10DeviceImpl11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x16f/0x1660 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_call_rm+0x5c/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? dpPrintf+0x54/0xf0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x6f/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_call_rm+0x5c/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? dpPrintf+0x54/0xf0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort9EvoAuxBus11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x213/0x410 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort19DeviceHDCPDetection5startEv+0x3c3/0x4c0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort8AuxRetry15readTransactionEiPhjj+0x1da/0x230 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort10DeviceImpl11getDpcdDataEjPhjPjS2_+0xa5/0x200 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort10DeviceImpl13getDSCSupportEv+0x50/0x1a0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl16processNewDeviceERKNS0_22ProcessNewDeviceParamsE+0x11c4/0x1b80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl25notifyLongPulseHotplugSSTEv+0xa21/0xf80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x1/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl23notifyLongPulseInternalEb+0x888/0xd20 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl15notifyLongPulseEb+0x28a/0x420 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvHandleHotplugEventDeferredWork+0x2ad/0x370 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvKmsKapiHandleEventQueueChange+0x9b/0x150 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? __pfx__main_loop+0x10/0x10 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_kthread_q_callback+0xe6/0x170 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _main_loop+0x11a/0x180 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? kthread+0xfd/0x250
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  ? ret_from_fork+0x22c/0x260
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  ? ret_from_fork_asm+0x1a/0x30
dec 05 17:21:02 NixDesktop kernel:  </TASK>
dec 05 17:21:02 NixDesktop kernel: INFO: task sway:1935 blocked for more than 368 seconds.
dec 05 17:21:02 NixDesktop kernel:       Tainted: G           OE       6.18.66 #1-NixOS
dec 05 17:21:02 NixDesktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
dec 05 17:21:02 NixDesktop kernel: task:sway            state:D stack:0     pid:1935  tgid:1935  ppid:1898   task_flags:0x400100 flags:0x00080003
dec 05 17:21:02 NixDesktop kernel: Call Trace:
dec 05 17:21:02 NixDesktop kernel:  <TASK>
dec 05 17:21:02 NixDesktop kernel:  __schedule+0x3e7/0x1350
dec 05 17:21:02 NixDesktop kernel:  ? filp_flush+0x58/0x80
dec 05 17:21:02 NixDesktop kernel:  schedule+0x27/0xa0
dec 05 17:21:02 NixDesktop kernel:  schedule_timeout+0xdc/0x120
dec 05 17:21:02 NixDesktop kernel:  __down_common+0xeb/0x2c0
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_drm_mode_closefb_ioctl+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  down+0x53/0x70
dec 05 17:21:02 NixDesktop kernel:  nvkms_ioctl_from_kapi+0x58/0xe0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  DestroySurface+0x54/0x70 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  nv_drm_framebuffer_destroy+0x43/0x50 [nvidia_drm]
dec 05 17:21:02 NixDesktop kernel:  drm_mode_closefb_ioctl+0x6f/0x90
dec 05 17:21:02 NixDesktop kernel:  drm_ioctl_kernel+0xae/0x100
dec 05 17:21:02 NixDesktop kernel:  drm_ioctl+0x2b9/0x5a0
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_drm_mode_closefb_ioctl+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  __x64_sys_ioctl+0xb9/0x100
dec 05 17:21:02 NixDesktop kernel:  do_syscall_64+0xd6/0x7f0
dec 05 17:21:02 NixDesktop kernel:  ? __x64_sys_fcntl+0xc1/0x120
dec 05 17:21:02 NixDesktop kernel:  ? do_syscall_64+0x110/0x7f0
dec 05 17:21:02 NixDesktop kernel:  ? fpregs_restore_userregs+0x5d/0x100
dec 05 17:21:02 NixDesktop kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
dec 05 17:21:02 NixDesktop kernel: RIP: 0033:0x76f2d0d26bdd
dec 05 17:21:02 NixDesktop kernel: RSP: 002b:00007fff67b39680 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
dec 05 17:21:02 NixDesktop kernel: RAX: ffffffffffffffda RBX: 0000588075555780 RCX: 000076f2d0d26bdd
dec 05 17:21:02 NixDesktop kernel: RDX: 00007fff67b39710 RSI: 00000000c00864d0 RDI: 000000000000000c
dec 05 17:21:02 NixDesktop kernel: RBP: 00007fff67b396d0 R08: 0000000000000000 R09: 0000000000000000
dec 05 17:21:02 NixDesktop kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 00007fff67b39710
dec 05 17:21:02 NixDesktop kernel: R13: 00000000c00864d0 R14: 000000000000000c R15: 00007fff67b399b0
dec 05 17:21:02 NixDesktop kernel:  </TASK>
dec 05 17:21:02 NixDesktop kernel: INFO: task sway:1935 blocked on a semaphore likely last held by task nvidia-modeset/:813
dec 05 17:21:02 NixDesktop kernel: task:nvidia-modeset/ state:R  running task     stack:0     pid:813   tgid:813   ppid:2      task_flags:0x208040 flags:0x00080000
dec 05 17:21:02 NixDesktop kernel: Call Trace:
dec 05 17:21:02 NixDesktop kernel:  <TASK>
dec 05 17:21:02 NixDesktop kernel:  ? sysvec_apic_timer_interrupt+0xe/0x80
dec 05 17:21:02 NixDesktop kernel:  ? osDevReadReg032+0x23/0x70 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _regRead.isra.0+0xdf/0x170 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? crashcatEngineLoadWayfinder_IMPL+0x2d/0x90 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? msgqRxGetReadAvailable+0x33/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? crashcatEngineGetNextCrashReport_IMPL+0x58/0x70 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? kgspHealthCheck_TU102+0x15e/0x420 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _kgspRpcDrainEvents+0xcf/0x1f00 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? intrIsVectorPending_TU102+0x1e/0x30 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? os_get_monotonic_time_ns+0x3a/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? intrGetPendingLowLatencyHwDisplayIntr_TU102+0x66/0xc0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _checkTimeout+0x125/0x330 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x16e/0x770 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? kgspRecvPoll_IMPL+0x142/0x770 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _issueRpcAndWait+0x281/0x9a0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? FinnRmApiGetSerializedSize+0x3c/0xd0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rpcRmApiControl_GSP+0x24f/0xb80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _tlsThreadEntryGet+0x82/0x90 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rmresControl_Prologue_IMPL+0xd7/0x220 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? dispapiControl_Prologue_IMPL+0x53/0x115 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? resControl_IMPL+0xe0/0x1c0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? dispapiControl_IMPL+0x137/0x1a0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? serverControl+0x4d4/0x5e0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _rmapiRmControl+0x79a/0xa20 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rmapiControlWithSecInfo+0x85/0x190 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? rmapiControlWithSecInfoTls+0x76/0xe0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _nv04ControlWithSecInfo.constprop.0+0x8c/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvDbg_vPrintf+0x60/0x280 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvDbg_Printf+0x30/0x40 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x6f/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_call_rm+0x4c/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort9EvoAuxBus11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x12c/0x410 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort10DeviceImpl11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x16f/0x1660 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_call_rm+0x5c/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? dpPrintf+0x54/0xf0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x6f/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? Nv04ControlKernel+0x48/0x80 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x16/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_call_rm+0x5c/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? dpPrintf+0x54/0xf0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvRmApiControl+0x6e/0x80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort9EvoAuxBus11transactionENS_6AuxBus6ActionENS1_4TypeEiPhjPjS5_hh+0x213/0x410 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort19DeviceHDCPDetection5startEv+0x3c3/0x4c0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort8AuxRetry15readTransactionEiPhjj+0x1da/0x230 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort10DeviceImpl11getDpcdDataEjPhjPjS2_+0xa5/0x200 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort10DeviceImpl13getDSCSupportEv+0x50/0x1a0 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl16processNewDeviceERKNS0_22ProcessNewDeviceParamsE+0x11c4/0x1b80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl25notifyLongPulseHotplugSSTEv+0xa21/0xf80 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvidia_modeset_rm_ops_alloc_stack+0x1/0xa0 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl23notifyLongPulseInternalEb+0x888/0xd20 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_nvidia_modeset_rm_ops_alloc_stack+0x10/0x10 [nvidia]
dec 05 17:21:02 NixDesktop kernel:  ? _ZN11DisplayPort13ConnectorImpl15notifyLongPulseEb+0x28a/0x420 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvHandleHotplugEventDeferredWork+0x2ad/0x370 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvKmsKapiHandleEventQueueChange+0x9b/0x150 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? __pfx__main_loop+0x10/0x10 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? nvkms_kthread_q_callback+0xe6/0x170 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? _main_loop+0x11a/0x180 [nvidia_modeset]
dec 05 17:21:02 NixDesktop kernel:  ? kthread+0xfd/0x250
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  ? ret_from_fork+0x22c/0x260
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  ? ret_from_fork_asm+0x1a/0x30
dec 05 17:21:02 NixDesktop kernel:  </TASK>
dec 05 17:21:02 NixDesktop kernel: INFO: task kworker/0:2:87947 blocked for more than 245 seconds.
dec 05 17:21:02 NixDesktop kernel:       Tainted: G           OE       6.18.66 #1-NixOS
dec 05 17:21:02 NixDesktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
dec 05 17:21:02 NixDesktop kernel: task:kworker/0:2     state:D stack:0     pid:87947 tgid:87947 ppid:2      task_flags:0x4208060 flags:0x00080000
dec 05 17:21:02 NixDesktop kernel: Workqueue: events console_callback
dec 05 17:21:02 NixDesktop kernel: Call Trace:
dec 05 17:21:02 NixDesktop kernel:  <TASK>
dec 05 17:21:02 NixDesktop kernel:  __schedule+0x3e7/0x1350
dec 05 17:21:02 NixDesktop kernel:  ? update_load_avg+0x7b/0x730
dec 05 17:21:02 NixDesktop kernel:  schedule+0x27/0xa0
dec 05 17:21:02 NixDesktop kernel:  schedule_timeout+0xdc/0x120
dec 05 17:21:02 NixDesktop kernel:  __down_common+0xeb/0x2c0
dec 05 17:21:02 NixDesktop kernel:  ? __schedule+0x3ef/0x1350
dec 05 17:21:02 NixDesktop kernel:  down+0x53/0x70
dec 05 17:21:02 NixDesktop kernel:  console_lock+0x2f/0x50
dec 05 17:21:02 NixDesktop kernel:  console_callback+0x21/0x190
dec 05 17:21:02 NixDesktop kernel:  process_one_work+0x196/0x360
dec 05 17:21:02 NixDesktop kernel:  worker_thread+0x15c/0x2c0
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_worker_thread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  kthread+0xfd/0x250
dec 05 17:21:02 NixDesktop kernel:  ? finish_task_switch.isra.0+0x96/0x310
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  ret_from_fork+0x22c/0x260
dec 05 17:21:02 NixDesktop kernel:  ? __pfx_kthread+0x10/0x10
dec 05 17:21:02 NixDesktop kernel:  ret_from_fork_asm+0x1a/0x30
dec 05 17:21:02 NixDesktop kernel:  </TASK>
dec 05 17:21:02 NixDesktop kernel: INFO: task kworker/0:2:87947 blocked on a semaphore likely last held by task systemd-logind:971
dec 05 17:21:18 NixDesktop sshd-session[93474]: Connection from 192.168.2.9 port 37544 on 192.168.2.72 port 22 rdomain ""
dec 05 17:21:18 NixDesktop sshd-session[93474]: Accepted key ED25519 SHA256:aPRwutiAP/KhARqSQGztj7m8G8bEH4zj/4w9fwS6dg0 found at /etc/ssh/authorized_keys.d/sticky:1
dec 05 17:21:18 NixDesktop sshd-session[93474]: Postponed publickey for sticky from 192.168.2.9 port 37544 ssh2 [preauth]
dec 05 17:21:18 NixDesktop sshd-session[93474]: Accepted key ED25519 SHA256:aPRwutiAP/KhARqSQGztj7m8G8bEH4zj/4w9fwS6dg0 found at /etc/ssh/authorized_keys.d/sticky:1
dec 05 17:21:18 NixDesktop sshd-session[93474]: Accepted publickey for sticky from 192.168.2.9 port 37544 ssh2: ED25519 SHA256:aPRwutiAP/KhARqSQGztj7m8G8bEH4zj/4w9fwS6dg0
dec 05 17:21:18 NixDesktop sshd-session[93474]: pam_unix(sshd:session): session opened for user sticky(uid=1000) by (uid=0)
dec 05 17:21:22 NixDesktop systemd[1]: systemd-logind.service: Processes still around after SIGKILL. Ignoring.
dec 05 17:21:40 NixDesktop systemd[1]: user.slice: Unit now frozen.
dec 05 17:21:40 NixDesktop systemd[1]: user-1000.slice: Unit now frozen-by-parent.
dec 05 17:21:40 NixDesktop systemd[1]: session-2.scope: Unit now frozen-by-parent.
dec 05 17:21:43 NixDesktop kernel: [drm:nv_drm_atomic_commit [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Flip event timeout on head 0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11.20261211.66c57d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/hhf3m2hsy8vm99f0v03w769wh8rxdmi5-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601425
