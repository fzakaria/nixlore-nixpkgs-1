From: "shwewo" <shwewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch --build-host requires sudo
Date: Wed, 10 Apr 2024 19:55:51 +0000
Message-ID: <303190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303190
X-GitHub-Login: shwewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For some reason, when using `nixos-rebuild switch --build-host user@remote --flake <path>` it requires a sudo password.
It works with `root@remote`, but i don't understand why i have to be root on the remote to deploy to localhost.

Output log:
```
warning: Git tree '/home/cute/dev/dotfiles' is dirty
building the system configuration...
warning: Git tree '/home/cute/dev/dotfiles' is dirty
trace: warning: `overrideScope'` (from `lib.makeScope`) has been renamed to `overrideScope`.
trace: warning: nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/ks8rfjlxd5hrinr37f3l56nnb38pdj3f-nixos-system-laptop-24.05.20240408.4cba8b5.drv^*'
sudo: a terminal is required to read the password; either use the -S option to read from standard input or configure an askpass helper
sudo: a password is required
```
I have also tried specifying --use-remote-sudo and being root on the localhost just in case, it doesn't help:
`NIX_SSHOPTS="-o RequestTTY=force" nixos-rebuild switch --build-host user@remote --use-remote-sudo --flake <path>`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `sudo nixos-rebuild switch --build-host user@remote` (it's important to specify user, not root)

### Expected behavior
I should be able to use --build-host without sudo on the remote user@remote

### Metadata
```console
cute@laptop ~> nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                             
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.11, NixOS, 24.05 (Uakari), 24.05.20240403.08b9151`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wx38bcq0bi8xhia8yq21syxlkf65fk4j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303190
