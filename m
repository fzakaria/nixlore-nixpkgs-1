From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-info is incorrect with channels disabled
Date: Sun, 15 Oct 2023 15:46:40 +0000
Message-ID: <261239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261239
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On a NixOS system configured by `flake.nix` and with channels disabled, `nix-info` incorrectly reports not multi-user.

That is, running `nix-info -m` shows
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11.20231009.f99e5f0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `not found`
```
despite NixOS obviously being multi-user. Running `nix-info -m -d` reveals the reason is it can't find nixpkgs.
```
...
++ desc_multi_user
++ nix-build --no-out-link /nix/store/hjbv2s4jcxpvq07lxl4dna860rsdd3qf-multiuser.nix
++ debuglog
++ '[' 1 -eq 1 ']'
++ cat
error:
       … while calling the 'import' builtin

         at /nix/store/hjbv2s4jcxpvq07lxl4dna860rsdd3qf-multiuser.nix:2:10:

            1| let
            2|   pkgs = import <nixpkgs> {};
             |          ^
            3| in pkgs.runCommand "diagnostics-multiuser"

       … while calling the 'findFile' builtin

         at /nix/store/hjbv2s4jcxpvq07lxl4dna860rsdd3qf-multiuser.nix:2:17:

            1| let
            2|   pkgs = import <nixpkgs> {};
             |                 ^
            3| in pkgs.runCommand "diagnostics-multiuser"

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)
++ printf no
+ fact 'multi-user?' no
...
```
Note that sandbox is `yes` because it also errors from the missing nixpkgs, not because the build fails because of the sandbox.

Since `nix-info` doesn't thread `-I`, the only thing that can be done is to set `$NIX_PATH`.  With channels enabled,
```
$ NIX_PATH=nixpkgs=flake:nixpkgs nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11.20231009.f99e5f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/0axp4y6hffffs95l5865szvpcmq9g08p-source`
```
this works as expected. However, with channels disabled, setting `$NIX_PATH` doesn't work, though `-I` does.

For example,
```sh
NIX_PATH="hi=bye" nix-instantiate --eval -E "builtins.nixPath"
```
evaluates to
```nix
[ ]
```
but
```sh
nix-instantiate -I "hi=bye" --eval -E "builtins.nixPath"
```
evaluates to
```
[ { path = "bye"; prefix = "hi"; } ]
```
I read [nix-channel.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/nix-channel.nix) but I'm still not quite sure why this happens. I think it's because there's no `nix-channel` binary, since the changes to `NIX_PATH`/`nix.nixPath`/`nix.settings.nix-path` shouldn't matter when the environmental variable is overwritten.

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure NixOS with `flake.nix`
2. set `nix.channel.enable = false;`
3. run `nix-info -m`

### Expected behavior
Either correctly load nixpkgs or thread a `-I` flag to `nix-build`.

### Notify maintainers

@aschmolck, @peng1999

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11.20231009.f99e5f0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `not found`
```
(I'm using a flake with nixpkgs pinned to f99e5f03cc0aa231ab5950a15ed02afec45ed51a)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261239
