From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Tue, 15 Oct 2024 17:10:33 +0000
Message-ID: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-rebuild [test|switch]` fails with the error of `attribute 'targetPlatforms' missing` for my machine, whose configurations include rust-based apps and `nixpkgs` input in `flake.nix` set to `github:nixos/nixpkgs/nixos-unstable` or `github:nixos/nixpkgs`

### Steps To Reproduce
1. set up `flake.nix` with `inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";`
2. `sudo nixos-rebuild test`

### Additional context
this error did not occur when `nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";`
[log from `nixos-rebuild test --show-trace` ](https://rentry.co/wkq6zvom)

### Notify maintainers
@alyssais

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348832
