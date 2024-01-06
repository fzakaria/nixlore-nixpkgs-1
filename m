From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.arcmenu: custom menu categories not working
Date: Sat, 06 Jan 2024 20:21:00 +0000
Message-ID: <279230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279230
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
if I implement a custom menu by storing the `.directory` file in `/nix/store/<hash-id>/share/desktop-directories/` folder, it does not appear in ArcMenu. I tested the `.directory` file in other menus (like XFCE) and it works. I have the issue only in ArcMenu in NixOS.

I also opened an [issue](https://gitlab.com/arcmenu/ArcMenu/-/issues/355) in upstream repository.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a package that installs a `.directory` file in `/nix/store/<hash-id>/share/desktop-directories/` (you can take as example [this package](https://github.com/Athena-OS/athena-nix/blob/main/pkgs/athena-config/default.nix) that contains [these](https://github.com/Athena-OS/athena-config/tree/main/share/desktop-directories) `.directory` files (only [00-blue-team.directory](https://github.com/Athena-OS/athena-config/blob/main/share/desktop-directories/00-blue-team.directory) and [00-red-team.directory](https://github.com/Athena-OS/athena-config/blob/main/share/desktop-directories/00-red-team.directory) are menus at top level, the other ones are sub-menus).
2. Reboot
3. Check Arcmenu and you can see the custom menu categories are not shown

### Expected behavior
Arcmenu must show custom menu categories.

### Notify maintainers
@dkabot

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.20231219.54aac08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279230
