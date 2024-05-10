From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang can't find headers when cross-compiling back to same platform
Date: Fri, 10 May 2024 17:52:24 +0000
Message-ID: <310651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310651
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build following expression on latest `nixos-unstable`:
```
let
  nixpkgs = builtins.getFlake "nixpkgs";
  pkgs = import nixpkgs {
    localSystem = "x86_64-linux";
    crossSystem = {
      system = "x86_64-linux";
      useLLVM = true;
      linker = "lld";
    };
  };
in
  pkgs.stdenv.mkDerivation {
    phases = ["build"];
    name = "test";
    build = ''
      echo "#include <iostream>" | $CXX -xc++ -E - > $out
    '';
  }
```
(It works, the problem is in something else)

### Build log
```
test-x86_64-unknown-linux-gnu> Running phase: build
test-x86_64-unknown-linux-gnu> <stdin>:1:10: fatal error: 'iostream' file not found
test-x86_64-unknown-linux-gnu>     1 | #include <iostream>
test-x86_64-unknown-linux-gnu>       |          ^~~~~~~~~~
test-x86_64-unknown-linux-gnu> 1 error generated.
```
### Additional context

Probably regression from #264865?

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/f0ssy3p6898x9k880l23mhd0fl6rvrb2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310651
