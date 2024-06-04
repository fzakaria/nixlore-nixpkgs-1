From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: homepage-dashboard
Date: Tue, 04 Jun 2024 18:19:21 +0000
Message-ID: <317259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317259
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *homepage-dashboard*

### Build log
```
❯ sudo nix flake update; sudo nixos-rebuild switch --upgrade-all --flake ./#$(hostname) --show-trace;
[sudo] password for thiago: 
building the system configuration...
error: hash mismatch in fixed-output derivation '/nix/store/0bx5mxcj2nnzqdigb0c1f8298vh7xzv1-source.drv':
         specified: sha256-EgZhk3NtuIjvFab0y9UdGYDR+Iw/0vg/uFxnzqKuloo=
            got:    sha256-K1brnHA4e8lHIXwpajdY6f+3/pgP8My4QznoYLmZNWw=
error: 1 dependencies of derivation '/nix/store/xyjmszg3yqyg9rfa0s93bngzcl3na98d-homepage-dashboard-0.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m6mba1rk03yk8jf67c3lxyj4hkki1xj9-unit-homepage-dashboard.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pcpf1zh8bjm3bmf0wb1i8p0gq87mbqgb-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mip8azqpblrins8n52ag674i126i1m5d-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vc8s0qbswjmmzcixq7kr5qf8apfbz2s4-nixos-system-ThiagoServer-24.11.20240604.50a127f.drv' failed to build

thiago in 🌐 ThiagoServer in .nixos on  main took 20s 
❯ nix log /nix/store/0bx5mxcj2nnzqdigb0c1f8298vh7xzv1-source.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/0bx5mxcj2nnzqdigb0c1f8298vh7xzv1-source.drv^*'

trying https://github.com/gethomepage/homepage/archive/v0.9.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
^M100 3942k  100 3942k    0     0  4299k      0 --:--:-- --:--:-- --:--:-- 4299k
unpacking source archive /build/v0.9.1.tar.gz

thiago in 🌐 ThiagoServer in .nixos on  main 
❯ nix log /nix/store/0bx5mxcj2nnzqdigb0c1f8298vh7xzv1-source.drv^*

trying https://github.com/gethomepage/homepage/archive/v0.9.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
^M100 3942k  100 3942k    0     0  4299k      0 --:--:-- --:--:-- --:--:-- 4299k
unpacking source archive /build/v0.9.1.tar.gz

```
### Additional context

Apparently this is a hash mismatch...

### Notify maintainers

@jnsgruk
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
I'm running nixos-unstable-small in a flake...
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2-zen1, NixOS, 24.11 (Vicuña), 24.11.20240603.518daac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/spwihdfvm85gcww812fj5r7ajdzd3yn6-source`

```
---

also, from this commit:[079edf9]( https://github.com/NixOS/nixpkgs/commit/079edf9c81f93606f47cef5fd3aec17afd39209a)

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317259
