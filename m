From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grimblast: respect `programs.hyprland.xwayland.enable = false;`
Date: Thu, 28 Mar 2024 06:12:39 +0000
Message-ID: <299658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299658
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The grimblast package doesn't respect the setting `programs.hyprland.xwayland.enable = false;`

Can the package be changed to accommodate this?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `grimblast` and set `programs.hyprland.xwayland.enable = false;`
2. `xwayland` will be installed as a dependency of hyprland-0.37.1 -> wlroots-hyprland-0.18.0-dev -> xwayland-23.2.4

### Expected behavior
`xwayland` is not installed.

### Additional context
https://github.com/NixOS/nixpkgs/pull/296446 added `inherit enableXWayland;`. Can this be used in the `grimblast` package as well?
https://github.com/NixOS/nixpkgs/issues/299433

### Notify maintainers
@donovanglover

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05pre603596.2726f127c15a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299658
