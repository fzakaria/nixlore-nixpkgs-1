From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprland: `xwayland` is still a dependency with `programs.hyprland.xwayland.enable = false;`
Date: Wed, 27 Mar 2024 07:34:52 +0000
Message-ID: <299433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299433
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`xwayland` is still a dependency when setting the following:
```
  programs.hyprland = {
    enable = true;
    xwayland.enable = false;
  };
```
The dependency is:

hyprland-0.37.1 -> wlroots-hyprland-0.18.0-dev -> xwayland-23.2.4

### Expected behavior
`xwayland` is not installed.

### Additional context
I know that you added `inherit enableXWayland;` in https://github.com/NixOS/nixpkgs/pull/296446 but it doesn't appear to work.

### Notify maintainers
@fufexan

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05pre602673.57e6b3a9e4eb`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/299433
