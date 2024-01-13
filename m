From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.prophet
Date: Sat, 13 Jan 2024 14:59:03 +0000
Message-ID: <280751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280751
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nix build .#python3Packages.prophet`

### Build log
```
error: builder for '/nix/store/djybirhg8h70xrc0dvnwnm6k6r694pli-python3.11-prophet-1.1.5.drv' failed with exit code 1;
       last 10 log lines:
       > writing manifest file 'prophet.egg-info/SOURCES.txt'
       > reading manifest file 'prophet.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > no previously-included directories found matching 'prophet/stan_model'
       > adding license file 'LICENSE'
       > writing manifest file 'prophet.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >        cmdstanpy>=1.0.4
       >        stanio~=0.3.0
       For full logs, run 'nix log /nix/store/djybirhg8h70xrc0dvnwnm6k6r694pli-python3.11-prophet-1.1.5.drv'.
```
### Additional context

stanio bump 708a5908502d4868a5d1c441bfbf207f49c5305a caused a build faliure.

### Notify maintainers

@tomasajt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[lblasc@obsidian:~/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-91-generic, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05.20230202.006c3bd"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280751
