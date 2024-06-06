From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urh package unable to be installed with uhd support
Date: Thu, 06 Jun 2024 05:20:14 +0000
Message-ID: <317649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317649
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm getting collision errors when trying to install the urh package with uhd support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. I'm on macOS 14.4.1, and using [this template](https://github.com/dustinlyons/nixos-config) as my starter template (uses nix-darwin, home-manager etc.)
2. I've added the following to ~/nixos-config/modules/shared/packages.nix:
```
urh
(urh.override { USRPSupport = true; })
]
```
4. I then run `nix run ./#build-switch`

### Expected behavior
The `urh` package should install with `uhd` support enabled.

### Screenshots
I get the following error when running build-switch:
```
❯ nix run ./#build-switch
warning: Git tree '/Users/foo/nixos-config' is dirty
Running build-switch for aarch64-darwin
Starting build...
warning: Git tree '/Users/foo/nixos-config' is dirty
error: builder for '/nix/store/p28jhkibpj822j660dgb27w2vxkf5dyw-system-path.drv' failed with exit code 255;
       last 1 log lines:
       > error: collision between `/nix/store/fz61idkkjgk4bnyjpk9vn3yvbvvcp7d1-urh-2.9.6/bin/.urh_cli-wrapped' and `/nix/store/c8nps5q2z4cv3wd9nspashz5prwg6v04-urh-2.9.6/bin/.urh_cli-wrapped'
       For full logs, run 'nix log /nix/store/p28jhkibpj822j660dgb27w2vxkf5dyw-system-path.drv'.
error: 1 dependencies of derivation '/nix/store/b1cwid91iv61dwcrjg4abzpbghns1hh4-darwin-system-24.11.20240529.ad57eef+darwin4.c0d5b8c.drv' failed to build
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@r-ryantm @sikmir @AndersonTorres

### Metadata
I'm sorry - this command doesn't seem to be working for me =(:
```
❯ nix-shell -p nix-info --run "nix-info -m"
error:
       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)


```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317649
