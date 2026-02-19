From: "FatngatirBilek" <FatngatirBilek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: intermittent suspend resume failure on proprietary drivers due to systemd freezing
Date: Thu, 19 Feb 2026 01:42:07 +0000
Message-ID: <371058.c3924193799@nixpkgs.nixlore.dev>
In-Reply-To: <371058@nixpkgs.nixlore.dev>
References: <371058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371058#issuecomment-3924193799
X-GitHub-Login: FatngatirBilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after doing `SYSTEMD_SLEEP_FREEZE_USER_SESSIONS` to `false` still can't suspend
`journalctl -b | grep -iE 'cosmic|suspend|sleep|resume|freeze|pm:|wakeup|acpi|nvidia|drm' | tail -n 120` 


```
Feb 19 08:33:04 nixos systemd[1]: Finished NVIDIA system suspend actions.
Feb 19 08:33:04 nixos systemd[1]: Starting System Suspend...
Feb 19 08:33:04 nixos systemd-sleep[5044]: User sessions remain unfrozen on explicit request ($SYSTEMD_SLEEP_FREEZE_USER_SESSIONS=0).
Feb 19 08:33:04 nixos systemd-sleep[5044]: This is not recommended, and might result in unexpected behavior, particularly
Feb 19 08:33:04 nixos systemd-sleep[5044]: in suspend-then-hibernate operations or setups with encrypted home directories.
Feb 19 08:33:04 nixos systemd-sleep[5044]: Performing sleep operation 'suspend'...
Feb 19 08:33:04 nixos kernel: PM: suspend entry (deep)
Feb 19 08:33:24 nixos kernel: Freezing user space processes failed after 20.000 seconds (1 tasks refusing to freeze, wq_busy=0):
Feb 19 08:33:24 nixos kernel: task:.cosmic-comp-wr state:D stack:0     pid:3513  tgid:3513  ppid:3158   task_flags:0x400000 flags:0x00080003
Feb 19 08:33:24 nixos kernel:  drm_mode_getconnector+0x148/0x490
Feb 19 08:33:24 nixos kernel:  ? __pfx_drm_mode_getconnector+0x10/0x10
Feb 19 08:33:24 nixos kernel:  drm_ioctl_kernel+0xae/0x100
Feb 19 08:33:24 nixos kernel:  drm_ioctl+0x27e/0x590
Feb 19 08:33:24 nixos kernel:  ? __pfx_drm_mode_getconnector+0x10/0x10
Feb 19 08:33:25 nixos bluetoothd[1119]: Controller resume with wake event 0x0
Feb 19 08:33:25 nixos kernel: PM: suspend exit
Feb 19 08:33:25 nixos kernel: PM: suspend entry (s2idle)
Feb 19 08:33:45 nixos kernel: Freezing user space processes failed after 20.003 seconds (1 tasks refusing to freeze, wq_busy=0):
Feb 19 08:33:45 nixos kernel: task:.cosmic-comp-wr state:D stack:0     pid:3513  tgid:3513  ppid:3158   task_flags:0x400000 flags:0x00080003
Feb 19 08:33:45 nixos kernel:  drm_mode_getconnector+0x148/0x490
Feb 19 08:33:45 nixos kernel:  ? __pfx_drm_mode_getconnector+0x10/0x10
Feb 19 08:33:45 nixos kernel:  drm_ioctl_kernel+0xae/0x100
Feb 19 08:33:45 nixos kernel:  drm_ioctl+0x27e/0x590
Feb 19 08:33:45 nixos kernel:  ? __pfx_drm_mode_getconnector+0x10/0x10
Feb 19 08:33:45 nixos systemd-sleep[5044]: Failed to put system to sleep. System resumed again: Device or resource busy
Feb 19 08:33:45 nixos bluetoothd[1119]: Controller resume with wake event 0x0
Feb 19 08:33:45 nixos kernel: PM: suspend exit
Feb 19 08:33:45 nixos systemd[1]: systemd-suspend.service: Main process exited, code=exited, status=1/FAILURE
Feb 19 08:33:45 nixos systemd[1]: systemd-suspend.service: Failed with result 'exit-code'.
Feb 19 08:33:45 nixos systemd[1]: Failed to start System Suspend.
Feb 19 08:33:45 nixos systemd[1]: Dependency failed for Suspend.
Feb 19 08:33:45 nixos systemd[1]: suspend.target: Job suspend.targetstart failed with result 'dependency'.
Feb 19 08:33:45 nixos systemd[1]: systemd-suspend.service: Consumed 2.542s CPU time, 2.2M memory peak, 64K read from disk.
Feb 19 08:33:45 nixos systemd-logind[1218]: Operation 'suspend' finished.
Feb 19 08:33:45 nixos hypridle[3731]: [LOG] Got PrepareForSleep from dbus with sleep false
Feb 19 08:33:45 nixos warp-svc[1147]: 2026-02-19T01:33:45.482Z DEBUG actor_connectivity::connectivity: New power state Wakeup
Feb 19 08:33:45 nixos warp-svc[1147]: 2026-02-19T01:33:45.482Z  INFO handle_power_status_changes{power_status=Wakeup}: actor_emergency_disconnect::handler: close time.busy=3.79µs time.idle=9.16µs
Feb 19 08:33:45 nixos warp-svc[1147]: 2026-02-19T01:33:45.482Z DEBUG main_loop:handle_update{update=PowerStatusChanged(..)}: warp::warp_service::actor_compat: Handling power status change new_power_status=Wakeup
Feb 19 08:33:45 nixos warp-svc[1147]: 2026-02-19T01:33:45.482Z DEBUG main_loop:handle_update{update=PowerStatusChanged(..)}: warp::warp_service::actor_compat: Reconnecting on Wakeup. Connectivity checks failed.
Feb 19 08:33:45 nixos systemd[1]: Stopped target Sleep.
Feb 19 08:33:45 nixos rtkit-daemon[3820]: Resumed scheduling 6 threads.
Feb 19 08:33:45 nixos systemd[1]: Starting NVIDIA system resume actions...
Feb 19 08:33:45 nixos systemd[1]: Starting Post-Resume Actions...
Feb 19 08:33:45 nixos hypridle[3731]: [LOG] Inhibited sleep with fd 10
Feb 19 08:33:45 nixos systemd[1]: post-resume.service: Deactivated successfully.
Feb 19 08:33:45 nixos systemd[1]: Finished Post-Resume Actions.
Feb 19 08:33:45 nixos systemd[1]: Reached target Post-Resume Actions.
Feb 19 08:33:45 nixos systemd[1]: Stopped target Post-Resume Actions.
Feb 19 08:33:45 nixos warp-svc[1147]:  power_state=Some(Suspend) disconnect_reason=None
Feb 19 08:33:46 nixos kernel: nvidia-modeset: nvidia-modeset: ACPI reported no NVIDIA native backlight available; attempting to use ACPI backlight.
Feb 19 08:33:46 nixos .cosmic-comp-wrapped[3513]: Error while handling udev event.
Feb 19 08:33:46 nixos .cosmic-comp-wrapped[3513]: Error while handling udev event.
Feb 19 08:33:46 nixos .cosmic-comp-wrapped[3513]: Unable to clear state: DRM access error: Failed to commit on clear_state on device `Some("/dev/dri/card1")` (Permission denied (os error 13))
Feb 19 08:33:46 nixos systemd[1]: nvidia-resume.service: Deactivated successfully.`

```
