From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord fails to start
Date: Wed, 10 Apr 2024 16:56:34 +0000
Message-ID: <303157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303157
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Discord fails to start. The full log when running `$ discord` is
```
[Nix] Disabling updates already done
Discord 0.0.47
Starting app.
Starting updater.
2024-04-10T16:51:02.810Z [Modules] Modules initializing
2024-04-10T16:51:02.811Z [Modules] Distribution: remote
2024-04-10T16:51:02.811Z [Modules] Host updates: disabled
2024-04-10T16:51:02.811Z [Modules] Module updates: enabled
2024-04-10T16:51:02.811Z [Modules] Module install path: /home/nils/.config/discord/0.0.47/modules
2024-04-10T16:51:02.811Z [Modules] Module installed file path: /home/nils/.config/discord/0.0.47/modules/installed.json
2024-04-10T16:51:02.811Z [Modules] Module download path: /home/nils/.config/discord/0.0.47/modules/pending
splashScreen.initSplash(false)
blackbox: 2024-04-10T16:51:02.850Z 0 

----------------------------------------------
blackbox: 2024-04-10T16:51:02.874Z 1 Discord starting: {"releaseChannel":"stable","version":"0.0.47"}, modulepath: /home/nils/.config/discord/0.0.47/modules
blackbox: 2024-04-10T16:51:02.880Z 2 ✅ webContents.created web1 ""
blackbox: 2024-04-10T16:51:02.887Z 3 ✅ window.created win1 "discord"
src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

[5797:0410/185103.299815:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=139
blackbox: 2024-04-10T16:51:03.301Z 4 ❌ child-process-gone { type: 'GPU', reason: 'crashed', exitCode: 139, serviceName: 'GPU' }
src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
2024-04-10T16:51:03.502Z [Modules] No updates to install
splashScreen: no-pending-updates
2024-04-10T16:51:03.503Z [Modules] Host is up to date.
2024-04-10T16:51:03.503Z [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
2024-04-10T16:51:03.594Z [Modules] No module updates available.
splashScreen: update-check-finished true 0 false
splashScreen.launchMainWindow: false
Optional module ./ElectronTestRpc was not included.
splashScreen.updateSplashState launching launching {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
blackbox: 2024-04-10T16:51:03.654Z 5 ✅ webContents.created web2 ""
blackbox: 2024-04-10T16:51:03.661Z 6 ✅ window.created win2 "Discord"
[5797:0410/185103.776574:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=139
(electron) 'gpu-process-crashed event' is deprecated and will be removed. Please use 'child-process-gone event' instead.
child-process-gone! child: GPU (undefined) exitCode: 139
blackbox: 2024-04-10T16:51:03.777Z 7 ❌ child-process-gone { type: 'GPU', reason: 'crashed', exitCode: 139, serviceName: 'GPU' }
notificationScreen.webContentsSend: win is invalid undefined.
blackbox: 2024-04-10T16:51:03.785Z 8 before-quit

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `discord`

I use X11 GNOME with an nvidia card and the proprietary nvidia driver, my full config is https://github.com/Nilstrieb/nixos/tree/483ab6368d4ab659fada94bac8a22729b46a6e96

### Expected behavior
Discord starts

### Additional context
Add any other context about the problem here.

### Notify maintainers

Probably related to #299552, which roughly coincides with when I started encountering this. @JohnRTitor @DontEatOreo

@MP2E @Scrumplex @Artturin @Infinidoge @jopejoe1

### Metadata

using nixos-unstable ff0dbd94265ac470dda06a657d5fe49de93b4599
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240406.ff0dbd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(nils): `"nixos"`
 - nixpkgs: `/nix/store/j10523yhkcc34478azkgcl70yzcx6j2j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303157
