From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch with --specialisation option doesn't set correct default boot entry
Date: Sun, 07 Jul 2024 10:49:00 +0000
Message-ID: <325233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325233
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running a `nixos-rebuild switch --specialisation foo` the default bootloader entry does not get updated.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Create a nixos config with two specialisations: `foo` and `bar`
2. Add this to the config: `boot.loader.systemd-boot.enable = true;`
3. `sudo nixos-rebuild --flake /path/to/configuration.nix switch --specialisation foo`

Observations:
- The configuration for `foo` and `bar` and the non-specialised config are built (good)
- The `foo` specialisation is activated (good)
- New boot entries for each config (`foo`, `bar` and non-specialised) are created (good)
- The default boot entry remains unchanged (bad)

### Expected behavior

#### (Opinionated) Optimal Behaviour

The new boot entry for the specialisation `foo` should be the default (somewhat related: #146641).

#### Still-Better-Than-Now Fixed Behaviour

The new boot entry with no specialisation should be the default.

### Additional context
- I am using `systemd-boot`. I do not know if other bootloaders are affected (see #154949)
- I am using flakes. I do not know if non-flake systems are affected.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix run "nixpkgs#nix-info" -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.20240704.c0d0be0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325233
