From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb build requires a lot more memory than before
Date: Thu, 18 Apr 2024 09:07:37 +0000
Message-ID: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mongodb is always built from source because of licensing issues.
In a virt-manager VM I install the unifi controller which depends on mongodb.

For mongodb to successfully compile, I had to increase `/tmpfs` from 4G, which were enough without mongodb, to 14GB.

Two days ago I run `nix flake update` and since then compiling mongodb always seems to run out of memory.

I increased the memory multiple times a few GB, but it always seems to run out of memory.
My last attempt was 32G RAM and 26GB `/tmpfs`.

I also changed the flake to install a different version of mongodb (default is 5.0.28) to use version 6.0.13, but that didn't seem to make a difference.
```nix
unifi = {
  enable = true;
  unifiPackage = pkgs.unifi8;
  openFirewall = true;
  mongodbPackage = pkgs.mongodb-6_0;
};
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add unifi service to flake
2. nixos-rebuild
3. ...

### Expected behavior

`top` and `df -h` show memory usage constantly increasing and after a while, close to the available RAM `/tmpfs` space, application windows start closing including the shell where `nixos-rebuild` runs.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305015
