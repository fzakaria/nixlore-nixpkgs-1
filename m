From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Basic flake.nix results in `error: attribute 'currentSystem' missing` on `nix build`
Date: Fri, 12 Apr 2024 23:04:03 +0000
Message-ID: <303736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303736
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have the following `flake.nix`:
```
{
  inputs = { utils.url = "github:numtide/flake-utils"; };

  outputs = { self, nixpkgs, utils }:
    utils.lib.eachDefaultSystem (system:
      let pkgs = import nixpkgs { };
      in { packages = { inherit (pkgs) hello; }; });
}
```
And I'm seeing the following error when attempting to build:
```
root@b62e2017d34d:/workspaces/bitbop# nix build .#hello
warning: Git tree '/workspaces/bitbop' is dirty
error:
       … while evaluating a branch condition
         at /nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source/pkgs/stdenv/booter.nix:64:9:
           63|       go = pred: n:
           64|         if n == len
             |         ^
           65|         then rnul pred

       … while calling the 'length' builtin
         at /nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source/pkgs/stdenv/booter.nix:62:13:
           61|     let
           62|       len = builtins.length list;
             |             ^
           63|       go = pred: n:

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'currentSystem' missing
       at /nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source/pkgs/top-level/impure.nix:17:43:
           16|   # (build, in GNU Autotools parlance) platform.
           17|   localSystem ? { system = args.system or builtins.currentSystem; }
             |                                           ^
           18|
root@b62e2017d34d:/workspaces/bitbop#
```

### Steps to reproduce
I've posted my complete setup, including `flake.lock` in [this gist](https://gist.github.com/samuela/75fe28089aeca86f89cb5b27e9c9f5aa).

## Technical details

```
root@b62e2017d34d:/workspaces/bitbop# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.22-linuxkit, Ubuntu, 24.04 (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/bjv2qk3gg1iv69rbama3q9aprcp6d9wp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303736
