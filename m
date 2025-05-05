From: "jeremypenner" <jeremypenner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mame: Crashes when attempting to use the debugger
Date: Mon, 05 May 2025 04:29:23 +0000
Message-ID: <404272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404272
X-GitHub-Login: jeremypenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The MAME debugger is unusable, because the debugger UI is implemented in QT, and the QT wrapper is disabled for this package. I am able to work around this in my configuration with the following expression:
```
    (pkgs.mame.overrideAttrs (finalAttrs: prevAttrs: { 
      dontWrapQtApps = false; 
      nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ pkgs.qt5.wrapQtAppsHook ];
    }))
```
However, building MAME from source is _intense_, and it would be very nice if I didn't need to do this.

### Steps to reproduce

Simply run `mame` with the `-debug` flag; no need to load any ROMs.
```
$ mame -debug
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```


### Expected behaviour

MAME doesn't crash; after loading a game, a debugger window appears showing the currently executing machine code

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-pre20250118-0795280
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jeremy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jeremy/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jeremy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jeremy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jeremy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/wzi241d1rfh8qiiwxjqg0ny42vh1ymch-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/97sjbj786ps8zi79767512agk979kg1n-lix-2.92.0-pre20250118-0795280/share`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`


### Notify maintainers

@thiagokokada @DimitarNestorov 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404272
