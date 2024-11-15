From: "ndean-bdaii" <ndean-bdaii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Bug] Custom tree-sitter grammars broken
Date: Fri, 15 Nov 2024 20:31:02 +0000
Message-ID: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274
X-GitHub-Login: ndean-bdaii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Updating to most recent nixpkgs-unstable breaks on build of neovim. When trying to do a `nh home switch` on a flake I get the error:
```
┏━ 1 Errors: 
┃ error:
┃        … while calling the 'derivationStrict' builtin
┃          at <nix/derivation-internal.nix>:9:12:
┃             8|
┃             9|   strict = derivationStrict drvAttrs;
┃              |            ^
┃            10|
┃ 
┃        … while evaluating derivation 'home-manager-generation'
┃          whose name attribute is located at /nix/store/c05d1sqfhkl93p3j5ykic68mgg…
┃ 
┃        … while evaluating attribute 'buildCommand' of derivation 'home-manager-ge…
┃          at /nix/store/c05d1sqfhkl93p3j5ykic68mgg1gsrvb-source/pkgs/build-support…
┃            58|         enableParallelBuilding = true;
┃            59|         inherit buildCommand name;
┃              |                 ^
┃            60|         passAsFile = [ "buildCommand" ]
┃ 
┃        … while evaluating the option `home.activation.installPackages.data':
┃ 
┃        … while evaluating definitions from `/nix/store/df93x7cn9344yn6ag9bccvkj5b…
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trac…
┃ 
┃        error: attribute 'origGrammar' missing
┃        at /nix/store/c05d1sqfhkl93p3j5ykic68mgg1gsrvb-source/pkgs/applications/ed…
┃           178|
┃           179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGr…
┃              |                                                       ^
┃           180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
┣━━━                                                             
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 15:14:54 after 14s
Error: 
   0: Command exited with status Exited(1)
```
The change happens in the file `pkgs/applications/editors/neovim/utils.nix` line 179, and appears to be added by this commit two days ago: https://github.com/NixOS/nixpkgs/commit/7f560e226f2c73370dfce11dcddb5377b3a923b9#diff-7bcde5ff83173c3032fdbc3addc7386ee1b86c5d6ce90bb33b0e54a853d6af70R179

I am using nixvim to build neovim in my home-manager environment, but updating the nixvim hash or not updating the nixvim hash makes no difference in my result. (building 2024-11-10 hash as opposed to 2024-11-13 hash)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Be on hash `github:NixOS/nixpkgs/aebe249544837ce42588aa4b2e7972222ba12e8f` for a flake using the `nixvim` module to add `neovim` to `home.packages` in a `home-manager` derivation.
2. confirm that `nh home switch` works (also confirmed with `home-manager switch --flake`
3. run `nix flake update nixpkgs --flake .` to just update the flake to the hash from the 13th (`github:NixOS/nixpkgs/24f0d4acd634792badd6470134c387a3b039dace`)
4. run `nh home switch` or `home-manager switch --flake` on the updated flake.

## Expected behavior

A build with no errors and updated generation.

## Screenshots

## Additional context

## Metadata
```
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4gw6pfywkpsb8nldgag81kzkys1vvkk4-nix-info
copying path '/nix/store/4gw6pfywkpsb8nldgag81kzkys1vvkk4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-48-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240617_daf1b6b`
 - channels(root): `"nixpkgs"`
 - channels(ndean): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/ndean/.nix-defexpr/channels/nixpkgs`
```
## Notify maintainers

@NixOS/neovim

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356274
