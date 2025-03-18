From: "rickswe" <rickswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.12-wasmer-1.1.1 marked as broken
Date: Tue, 18 Mar 2025 14:03:10 +0000
Message-ID: <390963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390963
X-GitHub-Login: rickswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Using Darwin nix version: nix (Nix) 2.22.1. MacOS 15.3.1

When running `nix-shell` on this shell.nix
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    python312
    python312Packages.pip
    python312Packages.setuptools
    python312Packages.wheel
    python312Packages.faiss
    python312Packages.torch
    python312Packages.torchvision
    python312Packages.torchaudio
    python312Packages.sentence-transformers
    python312Packages.numpy
    python312Packages.spacy
    python312Packages.wcwidth
    python312Packages.spotipy
    python312Packages.python-dotenv
    # python312Packages.coverage
  ];
```
I am getting this output
```nix
nix-shell --run fish
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'nix-shell'
         whose name attribute is located at /nix/store/mx6a3x2vfcyyrkpxnh064dxmpmkr56yj-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildInputs' of derivation 'nix-shell'
         at /nix/store/mx6a3x2vfcyyrkpxnh064dxmpmkr56yj-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:378:7:
          377|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          378|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          379|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.12-wasmer-1.1.1’ in /nix/store/mx6a3x2vfcyyrkpxnh064dxmpmkr56yj-nixpkgs/nixpkgs/pkgs/development/python-modules/wasmer/default.nix:74 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
I also changed my mac to python 3.12.9 and ignored the broken package and  I am getting this new error:
```nix
error: pathtools-0.1.2 not supported for interpreter python3.12
```
However on NIXOS unstable using Python 3.12.8 and nix (Nix) 2.24.12.
I do not get any errors when running `nix-shell --run fish`.

NIXOS info:
```nix
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05beta754461.d74a2335ac9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Steps to reproduce

Run the shell.nix provided above on Mac.

### Expected behaviour

Bring out the shell nix and install the dependencies.

### Screenshots

See code above

### Relevant log output
```console
See code above.
```
### Additional context

_No response_

### System metadata
```nix
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/598vvx2b3lk4p6gh90329mv0fh0a4inm-DarwinTools-1
  /nix/store/1ysw4h9l4gclh46sk1jmvsh8jxjnwmk9-nix-info
copying path '/nix/store/598vvx2b3lk4p6gh90329mv0fh0a4inm-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/1ysw4h9l4gclh46sk1jmvsh8jxjnwmk9-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390963
