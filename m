From: "mortymacs" <mortymacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim-unwrapped: attribute 'maintainers' missing
Date: Wed, 30 Apr 2025 08:51:14 +0000
Message-ID: <402998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402998
X-GitHub-Login: mortymacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Lately, when I update my flake.nix, I run into an issue where the `neovim-unwrapped` package fails to install because the 'maintainers' attribute seems to be missing.

### Steps to reproduce

This is the config:
```nix
  programs.neovim = {
    enable = true;
    vimAlias = true;
    viAlias = true;
    defaultEditor = true;
    package = pkgs.unstable.neovim-unwrapped;
  };
```
1. `nix flake update`
2. `home-manager switch --flake ".#main";`

### Expected behaviour

Should be able to install the package without any issues.

### Screenshots

_No response_

### Relevant log output
```console
warning: Git tree '/home/user/dotfiles' is dirty
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/...-source/pkgs/stdenv/generic/make-derivation.nix:396:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/...-source/pkgs/build-support/trivial-builders/default.nix:76:17:
           75|         enableParallelBuilding = true;
           76|         inherit buildCommand name;
             |                 ^
           77|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating definitions from `/nix/store/...-source/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'maintainers' missing
       at /nix/store/...-source/pkgs/applications/editors/neovim/wrapper.nix:332:13:
          331|             license
          332|             maintainers
             |             ^
          333|             platforms
```
### Additional context
Maybe it can be related to this change:
https://github.com/NixOS/nixpkgs/commit/05580f4b4433fda48fff30f60dfd303d6ee05d21#diff-647e8d1c5843195e278d71753f17d2183d961166104c8c55edc4cb93768579ddL367

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.20250427.26245db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/acmpqcz4y7dzn34qnn4h097zm97q7sm8-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402998
