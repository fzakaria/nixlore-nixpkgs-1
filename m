From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris: Source login prompts are blank
Date: Sat, 16 Mar 2024 20:28:34 +0000
Message-ID: <296496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296496
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In Lutris when trying to open a login prompt for a source (e.g. itch.io) it appears blank. It errors as show in the log below.

**Note:** This is unrelated to the `/run/user/1000/at-spi/bus_0: Permission denied` error that is causing a similar issue. That issue can be resolved by running lutris with: `__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=mesa lutris` when you need to login to a service.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Lutris
2. Run `lutris -d`
3. Activate a non-steam online source in preferences
4. Attempt to open the login prompt using the box on the left

### Expected behavior
The login prompt should open normally.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/60719255/da21d4b8-dd82-47fd-99e4-adce8deb0e44)

### Additional context
Lutris Logs: 

```
INFO     2024-03-16 15:29:07,338 [application.do_command_line:479]:Starting Lutris 0.5.16
INFO     2024-03-16 15:29:07,343 [startup.get_drivers:54]:Using NVIDIA drivers 550.54.14 for x86_64
INFO     2024-03-16 15:29:07,343 [startup.get_drivers:58]:GPU: NVIDIA GeForce GTX 1060 6GB
INFO     2024-03-16 15:29:07,344 [display.display_gpu_info:78]:GPU: 10DE:1B83 19DA:3451 (nvidia drivers)
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
DEBUG    2024-03-16 15:29:07,704 [xrandr._get_vidmodes:16]:Retrieving video modes from XrandR
DEBUG    2024-03-16 15:29:07,811 [lutris.get_missing_game_ids:206]:Checking for missing games
DEBUG    2024-03-16 15:29:10,145 [base.login:424]:Connecting to itch.io
libEGL warning: egl: failed to create dri2 screen
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
Could not determine the accessibility bus address
Failed to create EGL image from DMABufs with file descriptors 54, 55 and 56
```

### Notify maintainers

@Madouura 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05.20240314.d691274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/9mf8fkjw3vw1gm4s6j5fqlwrv5wf2knf-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296496
