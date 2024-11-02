From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion after 19a4941 ("nixos/resolvconf: add a resolvconf group")
Date: Sat, 02 Nov 2024 21:42:06 +0000
Message-ID: <353225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353225
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Evaluation of my NixOS configuration stopped working after 19a4941 ("nixos/resolvconf: add a resolvconf group"). Here's a minimal example that reproduces the infinite recursion:

https://gist.github.com/al3xtjames/3f716ab5243455dfd965ebbf6f34c8cb#file-flake-nix

And here's the output from `nixos-rebuild`:

https://gist.github.com/al3xtjames/3f716ab5243455dfd965ebbf6f34c8cb#file-nixos-rebuild-log

I think it's coming from the use of `config.users.groups.wheel.members` here:
```nix
{ config, lib, ... }: {
  users.users.root.openssh.authorizedKeys.keys = lib.concatMap
    (user: config.users.users."${user}".openssh.authorizedKeys.keys)
    config.users.groups.wheel.members;
  };
}
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild build --flake "git+https://gist.github.com/al3xtjames/3f716ab5243455dfd965ebbf6f34c8cb#seisho" --override-input nixpkgs github:NixOS/nixpkgs/19a494135aef450171149a6c328375fb3d96947a --no-write-lock-file` (fails due to infinite recursion)
2. `nixos-rebuild build --flake "git+https://gist.github.com/al3xtjames/3f716ab5243455dfd965ebbf6f34c8cb#seisho" --override-input nixpkgs github:NixOS/nixpkgs/9387bb897b3f3a562a905802933678352059d0c8 --no-write-lock-file` (fails due to unrelated assertions; this is the parent commit)

### Expected behavior

`nixos-rebuild` succeeded.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353225
