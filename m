From: "sceptri" <sceptri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia.withPackages fails to build with Knockout.jl
Date: Sat, 24 Feb 2024 10:24:14 +0000
Message-ID: <291103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291103
X-GitHub-Login: sceptri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `julia.withPackages` with package `Knockout.jl` as it tries to download [https://knockoutjs.com/downloads/knockout-3.4.2.js](https://knockoutjs.com/downloads/knockout-3.4.2.js).

### Steps To Reproduce
Using the following `shell.nix` it can be reproduced
```nix
let
  pkgs = import <nixpkgs> {};
  unstablePkgs = import <nixos-unstable> {};
  lib = import <lib> {};
  config = import <config> {};
in
  pkgs.mkShell {
    buildInputs = with pkgs;
      [(unstablePkgs.julia.withPackages
          [
            "Knockout"
          ]
      )];
  }
```
### Expected behavior
It creates a working environment with `Knockout.jl` available.

### Additional context
It also causes problems when building Julia env with `Observables`, `WebIO` or `Interact`

### Notify maintainers
@thomasjm @NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[sceptri@workstation:~/Downloads]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.4117.6832d0d99649`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291103
