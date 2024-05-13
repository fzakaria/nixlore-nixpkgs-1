From: "gfaster" <gfaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildFHSEnv` should set `SHELL`
Date: Mon, 13 May 2024 18:23:42 +0000
Message-ID: <311432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311432
X-GitHub-Login: gfaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`buildFHSEnv` does not set `SHELL`  to an FHS path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. With the following `shell.nix`
```nix
{ pkgs ? import <nixpkgs> {} }:
(pkgs.buildFHSEnv {
  name = "bug-env";
}).env
```
2. enter `nix-shell --pure`
3. `echo $SHELL`

### Expected behavior
`$SHELL` ought to be set to a path that conforms to FHS.

### Additional context
This was for a LFS build and I noticed late that tests were failing in a chroot because they were looking for bash in the store

### Notify maintainers

@pbsds (?)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.6869.651b4702e27a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311432
