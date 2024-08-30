From: "osvein" <osvein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Fri, 30 Aug 2024 09:48:20 +0000
Message-ID: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367
X-GitHub-Login: osvein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
winetricks doesn't work with `wineWow64Packages`.

winetricks fails to identify that the wine build is WoW64-enabled and tries to run `wine64`, which doesn't exist on WoW64 builds. The detection mechanism works by examining the architecture of the wine and wineserver binaries. This fails on NixOS because the real binaries are renamed to .wine and .wineserver. winetricks tries to examine the environment wrapper scripts instead, which obviously doesn't work.

The detection mechanism is implemented in the `winetricks_get_file_arch` procedure in winetricks, which is called from `winetricks_set_wineprefix`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix shell nixpkgs#wineWow64Packages.minimal nixpkgs#winetricks`
2. `$ winetricks`

### Expected behavior
winetricks should show its GUI and log this warning message to stderr:

    You apppear to be using Wine's new wow64 mode. Note that this is EXPERIMENTAL and not yet fully supported. If reporting an issue, be sure to mention this.

### Workaround
Create a link from `wine64` to `wine` somewhere in your PATH.

### Notify maintainers
winetricks blame (unmaintained): @vs49688
wine maintainers: @avnik @7c6f434c @bendlas @jmc-figueira @reckenrode 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.20240822.797f7dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/5z81la6av4j0ckp0w1949lxiwjyyykks-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338367
