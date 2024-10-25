From: "madfanat" <madfanat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope and Steam: Module <PATH> without build-id
Date: Fri, 25 Oct 2024 15:50:44 +0000
Message-ID: <351180.c2438181062@nixpkgs.nixlore.dev>
In-Reply-To: <351180@nixpkgs.nixlore.dev>
References: <351180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351180#issuecomment-2438181062
X-GitHub-Login: madfanat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anthr76, thank you for your reply! I added `extraLibraries = pkgs: [ pkgs.xorg.libxcb ];` and now I'm able to run games with Gamescope.

But I still see many other errors related to Gamescope, i.e. `steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring`.
And also some Steam related issues like `steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF cl>`  and many more.

  current journal -b log
```
окт 25 18:38:05 tim-desktop steam[2121]: pressure-vessel-wrap[5214]: W: Found more than one possible libdrm data directory from provider
окт 25 18:38:05 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:05 tim-desktop steam[2121]: fsync: up and running.
окт 25 18:38:05 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:05 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:05 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:05 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:06 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:06 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:06 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:06 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:06 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:06 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:07 tim-desktop steam[2121]: chdir "/home/tim/.local/share/Steam/steamapps/common/Fallout76"
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF cl>
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF cl>
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF cl>
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF cl>
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  console: gamescope version 3.15.11 (gcc 13.3.0)
окт 25 18:38:07 tim-desktop steam[2121]: No CAP_SYS_NICE, falling back to regular-priority compute and threads.
окт 25 18:38:07 tim-desktop steam[2121]: Performance will be affected.
окт 25 18:38:07 tim-desktop steam[2121]: Adding process 5428 for gameID 1151340
окт 25 18:38:07 tim-desktop xdg-desktop-portal-kde[1660]: xdp-kde-settings: Namespace  "org.gnome.desktop.interface"  is not supported
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  wlserver: Successfully initialized libei for input emulation!
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Error] wlserver: [xwayland/sockets.c:64] Failed to bind socket @/tmp/.X11-unix/X0: Add>
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  wlserver: [xwayland/server.c:107] Starting Xwayland on :1
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  wlserver: Successfully initialized libei for input emulation!
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Error] wlserver: [xwayland/sockets.c:64] Failed to bind socket @/tmp/.X11-unix/X0: Add>
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  wlserver: [xwayland/server.c:107] Starting Xwayland on :1
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop steam[2121]: Adding process 5450 for gameID 1151340
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  pipewire: stream state changed: connecting
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  pipewire: stream state changed: paused
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  pipewire: stream available on node ID: 83
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  xwm: Embedded, no cursor set. Using left_ptr by default.
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  vblank: Using timerfd.
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  xdg_backend: PreferredMetadata: Red: 0.64 0.33, Green: 0.3 0.6, Blue: 0.15 0.06>
окт 25 18:38:07 tim-desktop steam[2121]: [gamescope] [Info]  edid: Patching res 800x1280 -> 1920x1080
окт 25 18:38:07 tim-desktop steam[2121]: Adding process 5460 for gameID 1151340
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop pkexec[5466]: pam_unix(polkit-1:session): session opened for user root(uid=0) by tim(uid=1000)
окт 25 18:38:07 tim-desktop gamemoded[1400]: ERROR: Failed to open file for read /sys/class/powercap/intel-rapl/intel-rapl:0/intel-rapl:0:0/>
окт 25 18:38:07 tim-desktop pkexec[5471]: pam_unix(polkit-1:session): session opened for user root(uid=0) by tim(uid=1000)
окт 25 18:38:07 tim-desktop gamemoded[1400]: ERROR: Skipping ioprio on client [5465,5465]: ioprio was (7) but we expected (4)
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop steam[2121]: Adding process 5463 for gameID 1151340
окт 25 18:38:07 tim-desktop steam[2121]: Adding process 5465 for gameID 1151340
окт 25 18:38:07 tim-desktop gamemoded[1400]: ERROR: Addition requested for already known client 5465 [/nix/store/ph44jcx3ddmlwh394mh1wb7f1qi>
окт 25 18:38:07 tim-desktop steam[2121]: gamemodeauto:
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop gamemoded[1400]: ERROR: Skipping ioprio on client [5477,5477]: ioprio was (7) but we expected (4)
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop gamemoded[1400]: ERROR: Addition requested for already known client 5477 [/home/tim/.local/share/Steam/ubuntu12_>
окт 25 18:38:07 tim-desktop steam[2121]: gamemodeauto:
окт 25 18:38:07 tim-desktop steam[2121]: ERROR: ld.so: object '/home/tim/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PREL>
окт 25 18:38:07 tim-desktop gamemoded[1400]: ERROR: Skipping ioprio on client [5478,5478]: ioprio was (7) but we expected (4)
окт 25 18:38:07 tim-desktop gamemoded[1400]: ERROR: Skipping ioprio on client [5478,5478]: ioprio was (7) but we expected (0)
окт 25 18:38:07 tim-desktop steam[2121]: Adding process 5477 for gameID 1151340
окт 25 18:38:07 tim-desktop steam[2121]: Adding process 5478 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: pressure-vessel-wrap[5477]: W: Found more than one possible libdrm data directory from provider
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5615 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: ProtonFixes[5615] INFO: Running protonfixes
окт 25 18:38:08 tim-desktop steam[2121]: ProtonFixes[5615] INFO: Running checks
окт 25 18:38:08 tim-desktop steam[2121]: ProtonFixes[5615] INFO: All checks successful
окт 25 18:38:08 tim-desktop steam[2121]: ProtonFixes[5615] INFO: Using global defaults for "Fallout 76" (1151340)
окт 25 18:38:08 tim-desktop steam[2121]: ProtonFixes[5615] INFO: No global protonfix found for "Fallout 76" (1151340)
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: fsync: up and running.
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5616 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5617 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5618 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5621 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5623 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5626 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5635 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5648 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: Adding process 5654 for gameID 1151340
окт 25 18:38:08 tim-desktop steam[2121]: ERROR: ld.so: object 'libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (cannot open shared>
окт 25 18:38:08 tim-desktop steam[2121]: wine: using kernel write watches, use_kernel_writewatch 1.
окт 25 18:38:08 tim-desktop steam[2121]: ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
окт 25 18:38:10 tim-desktop steam[2121]: ATTENTION: default value of option vk_khr_present_wait overridden by environment.
окт 25 18:38:10 tim-desktop steam[2121]: ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
окт 25 18:38:10 tim-desktop steam[2121]: ATTENTION: default value of option vk_khr_present_wait overridden by environment.
окт 25 18:38:10 tim-desktop steam[2121]: ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
окт 25 18:38:10 tim-desktop steam[2121]: ATTENTION: default value of option vk_khr_present_wait overridden by environment.
окт 25 18:38:10 tim-desktop steam[2121]: ATTENTION: default value of option vk_xwayland_wait_ready overridden by environment.
окт 25 18:38:10 tim-desktop steam[2121]: [gamescope] [Info]  xdg_backend: Changed refresh to: 59.951hz
окт 25 18:38:10 tim-desktop steam[2121]: Adding process 5712 for gameID 1151340
окт 25 18:38:10 tim-desktop steam[2121]: Fossilize INFO: Overriding serialization path: "/home/tim/.local/share/Steam/steamapps/shadercache/>
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 3 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:10 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop kded6[1554]: Registering ":1.85/StatusNotifierItem" to system tray
окт 25 18:38:12 tim-desktop kded6[1554]: Service  ":1.85" unregistered
окт 25 18:38:12 tim-desktop kded6[1554]: Registering ":1.86/StatusNotifierItem" to system tray
окт 25 18:38:12 tim-desktop kded6[1554]: Service  ":1.86" unregistered
окт 25 18:38:12 tim-desktop kded6[1554]: Registering ":1.87/StatusNotifierItem" to system tray
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority -10 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop kded6[1554]: Service  ":1.87" unregistered
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority -10 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 0 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 0 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority -10 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority -10 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:12 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:13 tim-desktop steam[2121]: wine: setpriority 0 for pid -1 failed: 3
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:13 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:13 tim-desktop steam[2121]: wine: setpriority 0 for pid -1 failed: 3
окт 25 18:38:13 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:13 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:14 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:15 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:16 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:17 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:18 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:18 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:18 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:18 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:18 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:18 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:21 tim-desktop steam[2121]: wine: setpriority 2 for pid -1 failed: 3
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:23 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:24 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:25 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:26 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:27 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:28 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:29 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:30 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:31 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:31 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:31 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:31 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:31 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:32 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:33 tim-desktop steam[2121]: [gamescope] [Warn]  xwm: got the same buffer committed twice, ignoring.
окт 25 18:38:34 tim-desktop steam[2121]: pid 5619 != 5618, skipping destruction (fork without exec?)
окт 25 18:38:34 tim-desktop gamemoded[1400]: ERROR: Skipping ioprio on client [5465,5465]: ioprio was (7) but we expected (0)
окт 25 18:38:34 tim-desktop steam[2121]: [gamescope] [Info]  launch: Primary child shut down!
окт 25 18:38:34 tim-desktop steam[2121]: (EE) failed to read Wayland events: Broken pipe
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 created interface SteamController007 / Controller
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 created interface SteamInput001 / Controller
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 created interface SteamUser020 / User
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 created interface SteamUser021 /
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 created interface SteamUtils009 / Utils
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 created interface SteamUtils010 /
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 method call count for IClientUtils::RecordSteamInterfaceCreation : 7
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 method call count for IClientUtils::GetAPICallResult : 1
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 method call count for IClientUtils::GetAppID : 9
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 method call count for IClientUser::GetEncryptedAppTicket : 1
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 method call count for IClientUser::RequestEncryptedAppTicket : 1
окт 25 18:38:34 tim-desktop steam[2121]: Game 1151340 method call count for IClientUser::GetSteamID : 1
окт 25 18:38:34 tim-desktop steam[2121]: Uploaded AppInterfaceStats to Steam
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5712 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5686 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5669 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5654 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5648 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5635 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5626 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5623 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5621 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5618 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5617 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5616 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5615 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5478 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5477 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5465 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5463 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5460 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5450 for gameID 1151340
окт 25 18:38:34 tim-desktop steam[2121]: Removing process 5428 for gameID 1151340
окт 25 18:38:36 tim-desktop pkexec[5816]: pam_unix(polkit-1:session): session opened for user root(uid=0) by tim(uid=1000)
окт 25 18:38:36 tim-desktop pkexec[5822]: pam_unix(polkit-1:session): session opened for user root(uid=0) by tim(uid=1000)
окт 25 18:38:36 tim-desktop gamemoded[1400]: ERROR: Could not inspect tasks for client [5477]! Skipping ioprio optimisation.
окт 25 18:38:36 tim-desktop gamemoded[1400]: ERROR: Unable to find executable for PID 5477: No such file or directory
```
