From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma6: black screen with a cursor after login
Date: Tue, 28 May 2024 04:38:24 +0000
Message-ID: <315246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315246
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After logging in using a fresh user, plasma6 showed only a black screen with a cursor. (see screenshot 1)

`plasmashell` refused to start, as it could not connect to `kactivitymanagerd`.

```
kde.plasmashell: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
kde.plasmashell: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system for the daemon to be activatable.
```

Full log see [plasmashell.txt](https://github.com/NixOS/nixpkgs/files/15464153/plasmashell.txt).

However, `kactivitymanagerd` seem started normally.

```
May 28 12:42:16 pc systemd[2838]: Started KActivityManager Activity manager Service
```

Full log see [kactivitymanagerd.txt](https://github.com/NixOS/nixpkgs/files/15464158/kactivitymanagerd.txt).

In d-spy, `org.kde.ActivityManager` could be found in session dbus (see screenshot 2).

dbus services complained a lot of "duplicate name". See [dbus.txt](https://github.com/NixOS/nixpkgs/files/15464160/dbus.txt).

All logs (`journalctl -b 0`) see [log.txt](https://github.com/NixOS/nixpkgs/files/15464165/log.txt).

### Steps To Reproduce

Use [this](https://github.com/CHN-beta/nixos/tree/next) flake. (`nixosConfigurations.pc`)

I have tried these modifications but nothing works (on branch `next-debug`):

1. switch to default kernel (`linuxPackages`) without any custom patch.
2. disable cuda and `hostPlatform.gcc.arch = "znver4"`.
3. disable all home-manager stuff and impermanence mount about directories under the user home, to keep the home directory as clean as possible.
4. use X11 instead of Wayland.
5. switch between Nvidia graphic card only and amd+nvidia hybrid offload.
6. add `nvidia-drm.fbdev=1` to the kernel parameter. 

The same problem also exist on @Cryolitia 's GPD ([This flake](https://github.com/cryolitia/nixos-config), `nixosConfigurations.cryolitia-gpd-nixos`).

### Expected behavior

Plasma started with the default wallpaper and status bar.

### Screenshots

![](https://github.com/NixOS/nixpkgs/assets/35858462/a9ccb9b1-8dff-4c6d-aeef-43da142f2bc1)

![](https://github.com/NixOS/nixpkgs/assets/35858462/7b7305fa-c9cd-4eca-87be-cfa35281dac5)

### Notify maintainers

I am not sure which people should I notify, as I could not which part of nixpkgs led to this problem.

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.9.1-cachyos, NixOS, 24.05 (Uakari), 24.05`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.2`
- nixpkgs: `/nix/store/gy21mdwskf5343sdmwra2x1rm9z24bix-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315246
