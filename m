From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pointing nix-build to a symlink to nixpkgs to build an isoImage fails
Date: Mon, 12 Feb 2024 00:41:46 +0000
Message-ID: <288170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288170
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix-build -I nixpkgs=/media/cruft/nixpkgs-link '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix`
results in
`error: The option 'system.installer.channel.enable' in '/media/cruft/nixpkgs-link/nixos/modules/installer/cd-dvd/channel.nix' is already declared in '/media/cruft/nixpkgs/nixos/modules/installer/cd-dvd/channel.nix'.`

note that the two paths there are different,
`nixpkgs-link` is a link to `nixpkgs`

### Steps To Reproduce
Steps to reproduce the behavior:
1. write a NixOS config (here named `iso.nix`)
    1. actual file used (extension changed to `.txt`) [iso.txt](https://github.com/NixOS/nixpkgs/files/14234594/iso.txt)
2. clone nixpkgs into a directory (here `/media/cruft/nixpkgs`)
3. create a symlink to the nixpkgs clone (here `/media/cruft/nixpkgs-link`)
4. run `nix-build -I nixpkgs=/media/cruft/nixpkgs-link '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix`
    1. this is just how i encountered it, if there's a better minimal conflict example, please share
5. error shown above
6. run the same command with `nixpkgs=` set to the direct path and see it work

### Expected behavior
`nix-build` to follow non-looping symlinks indefinitely

### Notify maintainers
no idea who to tag here, i don't even know if this is the right repo for reporting this issue

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 24.05 (Uakari), 24.05.git.c81209bd7a38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"musnix, nixos"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288170
