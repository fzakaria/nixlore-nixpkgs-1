From: "DallenB4" <DallenB4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Davinci Resolve missing Wayland plugins
Date: Fri, 13 Sep 2024 18:37:23 +0000
Message-ID: <341634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341634
X-GitHub-Login: DallenB4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running Davinci Resolve on Wayland defaults to using XWayland, so we have to override with `QT_QPA_PLATFORM=wayland`. However, this results in a crash. Checking the logs at `~/.local/share/DaVinciResolve/logs/ResolveDebug.txt` shows the error:
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

Showing the plugins in davinci-resolve's install directory, we find that libqwayland.so is missing.
```console
$ ls /nix/store/mwsjk486mpdrkr9cz08wpzkbk3bhq9l2-davinci-resolve-studio-19.0/libs/plugins/platforms/
libqlinuxfb.so  libqminimal.so  libqoffscreen.so  libqxcb.so
```

I have tried installing qt5.qtwayland and adding qt5.qtwayland to the FHS targetPkgs. A side note that qt5.qtwayland doesn't seem to have the plugin file. But I'm not super familiar with qt, so ¯\\_(ツ)_/¯
```console
$ ls /nix/store/qbl3gcqvh8yxba26n04hvfdljdgmp5df-qtwayland-5.15.14/lib
libQt5WaylandClient.la    libQt5WaylandClient.so.5.15     libQt5WaylandCompositor.so
libQt5WaylandClient.prl   libQt5WaylandClient.so.5.15.14  libQt5WaylandCompositor.so.5
libQt5WaylandClient.so    libQt5WaylandCompositor.la      libQt5WaylandCompositor.so.5.15
libQt5WaylandClient.so.5  libQt5WaylandCompositor.prl     libQt5WaylandCompositor.so.5.15.14
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install davinci-resolve
2. Run with `QT_QPA_PLATFORM=wayland`
3. Check error logs

### Expected behavior
Davinci Resolve starts in Wayland mode, as advertised in version 19.0.

### Notify maintainers

@amarshall @jshcmpbll @orivej

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341634
