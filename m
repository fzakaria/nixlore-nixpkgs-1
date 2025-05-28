From: "NapoleonWils0n" <NapoleonWils0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.torch-bin: future-1.0.0 not supported for Python 3.13
Date: Wed, 28 May 2025 12:23:57 +0000
Message-ID: <411725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411725
X-GitHub-Login: NapoleonWils0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

openai-whisper: future-1.0.0 not supported for Python 3.13 on nixos 25.05

i getting an error trying to use cuda with openai-whisper on nixos 25.05
future-1.0.0 not supported for Python 3.13

using either a shell.nix or a flake.nix

`{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    (pkgs.python313Packages.openai-whisper.override {
      triton = pkgs.python313Packages.triton-cuda;
      torch = pkgs.python313Packages.pytorch-bin.override {
        triton = pkgs.python313Packages.triton-cuda;
      };
    })
    pkgs.cudaPackages.cudatoolkit
  ];

  shellHook = ''
    echo "Welcome to the Whisper CUDA environment!"
    echo "Run 'whisper input.mp3 --model small --device cuda' to transcribe."
  '';
}`

i tried overriding and removing future dependency without success.
future is not a direct dependency of openai-whisper, but rather a transitive dependency.

im not sure if its related to overriding torch to enable cuda or maybe tiktoken

whisper was working with cuda on python 3.11 but not python 3.13

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nix develop
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nix-shell'
         whose name attribute is located at /nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'nix-shell'
         at /nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source/pkgs/stdenv/generic/make-derivation.nix:535:13:
          534|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          535|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          536|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: future-1.0.0 not supported for interpreter python3.13
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802491.7c43f080a7f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/d0gkkdlqbd27j94malk85bqi1qircfia-nixos-25.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411725
