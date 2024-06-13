From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway and Hyprland modules incompatible
Date: Thu, 13 Jun 2024 18:44:58 +0000
Message-ID: <319630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319630
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It is impossible to have both sway and hyprland enabled at the same time.

### Steps To Reproduce
```
programs.sway.enable = true;
programs.hyprland.enable = true;
```
then nixos-rebuild results in:
```
...
error: The option `xdg.portal.wlr.enable' has conflicting definition values:
       - In `/nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/nixos/modules/programs/wayland/sway.nix': true
       - In `/nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/nixos/modules/programs/wayland/hyprland.nix': false
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
### Expected behavior
Have a system with both sway and hyprland available simultaneously.

### Additional context

Caused by #315827.

### Notify maintainers

@wozeparrot @fufexan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.05 (Uakari), 24.05.20240517.4a6b83b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319630
