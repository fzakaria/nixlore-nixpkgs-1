From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-workspace: plasma-kcminit-phase1 fails
Date: Sat, 15 Mar 2025 16:55:35 +0000
Message-ID: <390179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390179
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

during boot, the kde gets stuck on the splash screen until it eventually times out

The `plasma-kcminit-phase1` unit fails: `Service 'org.kde.kcminit' does not exist.`:

```
❯ systemctl --user --failed
  UNIT                          LOAD   ACTIVE SUB    DESCRIPTION                                      
● plasma-kcminit-phase1.service loaded failed failed KDE Configuration Module Initialization (Phase 1)

Legend: LOAD   → Reflects whether the unit definition was properly loaded.
        ACTIVE → The high-level unit activation state, i.e. generalization of SUB.
        SUB    → The low-level unit activation state, values depend on unit type.

1 loaded units listed.

```


### Steps to reproduce

Enable and boot into a KDE Plasma 6 desktop.

### Expected behaviour

Desktop should load normally, without any errors

### Screenshots

_No response_

### Relevant log output

```console
-- Boot f51e4e24e2b7428bb9a549ae533dd11c --
Mar 15 17:45:17 fw13 systemd[4233]: Starting KDE Configuration Module Initialization (Phase 1)...
Mar 15 17:45:17 fw13 qdbus[4492]: Service 'org.kde.kcminit' does not exist.
Mar 15 17:45:17 fw13 systemd[4233]: plasma-kcminit-phase1.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Mar 15 17:45:17 fw13 systemd[4233]: plasma-kcminit-phase1.service: Failed with result 'exit-code'.
Mar 15 17:45:17 fw13 systemd[4233]: Failed to start KDE Configuration Module Initialization (Phase 1).
~
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/q1x9984djhsfhiyhs5lmf4ck1k08jbwg-plasma-workspace-6.3.3/etc/xdg/nix/nix.conf:/nix/store/bl8ryy0qyrggjngb7wa1r7zdlki9d6l9-kglobalacceld-6.3.3/etc/xdg/nix/nix.conf:/nix/store/0amcxab22bpkr7fghv2c1p1w4fwj7m75-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/q1x9984djhsfhiyhs5lmf4ck1k08jbwg-plasma-workspace-6.3.3/etc/xdg/nix/nix.conf:/nix/store/bl8ryy0qyrggjngb7wa1r7zdlki9d6l9-kglobalacceld-6.3.3/etc/xdg/nix/nix.conf:/nix/store/0amcxab22bpkr7fghv2c1p1w4fwj7m75-baloo-6.11.0/etc/xdg/nix/nix.conf:/nix/store/q1x9984djhsfhiyhs5lmf4ck1k08jbwg-plasma-workspace-6.3.3/etc/xdg/nix/nix.conf:/nix/store/bl8ryy0qyrggjngb7wa1r7zdlki9d6l9-kglobalacceld-6.3.3/etc/xdg/nix/nix.conf:/nix/store/0amcxab22bpkr7fghv2c1p1w4fwj7m75-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/riqr33jgc60nsk8w2d0blq17y8skp0yn-lix-2.91.1/share`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`


### Notify maintainers

@NixOS/qt-kde @ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390179
