From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.nvim-java: failed to install with error `Alias lua-async-await is still in vim-plugins`
Date: Sat, 18 Jan 2025 19:14:05 +0000
Message-ID: <374866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374866
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am trying to setup nvim-java plugin on neovim with nixCats. However, when I try to run `home-manager switch --flake .` it fails with `error: Alias lua-async-await is still in vim-plugins`. I then tried to install it directly in home-manager with `home.packages` and it shows me the same error. Removing the package or installing a different vim plugin and it works fine.

I searched up lua-async-await and it appears to be a vim plugin as well, which is packaged in the unstable channel without a maintainer. I try to install it out of curiosity and it also failed to install.  I assume the problem is either in the nvim-java package or lua-async-await package.

### Steps to reproduce

add `vimPlugins.nvim-java` in `home.packages` inside `home.nix` file
run `home-manager switch --flake .`

I am using unstable as an overlay, so for me it looks like:
```nix
home.packages = with pkgs; [
 ...
] ++ [unstable.pkgs.vimPlugins.nvim-java];
```
### Expected behaviour

nvim-java plugin gets installed and does not throw error.

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source/pkgs/build-support/trivial-builders/default.nix:59:17:
           58|         enableParallelBuilding = true;
           59|         inherit buildCommand name;
             |                 ^
           60|         passAsFile = [ "buildCommand" ]

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating definitions from `/nix/store/cd0q2vk9vqwjg9rcilymm4x8f4n673zi-source/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Alias lua-async-await is still in vim-plugins
```
### Additional context

I am running nixos 24.11 with unstable 25.05 as an overlay. Everything neovim related packages are installed with the unstable packages.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.20250115.e24b4c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374866
