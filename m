From: "Dokkae6949" <Dokkae6949@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: catppuccin-cursors incorrect symlinks with home-manager
Date: Sat, 22 Jun 2024 15:02:30 +0000
Message-ID: <321781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321781
X-GitHub-Login: Dokkae6949
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `Catppuccin-{color}-{variant}-Cursors` symlink inside of `~/.icons` is incorrect.
Well.. It is not directly incorrect. Rather the symlink at the location it's pointing to is incorrect.
Meaning `~/.icons ---> .../homa-manager-files/.icons -/-> .../catppuccin-cursors/share/icons`

The link between:
`.../homa-manager-files/.icons -/-> .../catppuccin-cursors/share/icons`
is broken as it points to a folder that doesn't exist. (it should link to an all lower case folder)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install catppuccin-cursors with home-manager
2. Select / Apply the cursors in your display manager.
3. It doesn't work / It will fallback to the default cursor as it can't find the catppuccin ones.

### Expected behavior

The catppuccin cursors should be used by the window manager.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/90514461/40675406-6004-4966-bc1c-5c8e94331287)

### Additional context
I'm using `Hyprland` with `hyprcursor` but also have everything setup for xcursor usage.

### Notify maintainers

@isabelroses

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.11 (Vicuña), 24.11.20240605.e8057b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(kurisu): `""`
 - nixpkgs: `/nix/store/8s55w0927lh3mdbkxf434zb0c5hqsz8z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321781
