From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: fishPlugins.fzf-fish
Date: Fri, 23 May 2025 07:40:43 +0000
Message-ID: <410069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410069
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2795c506fe8fb7b03c36ccb51f75b6df0ab2553f

### Introduction

Hey!

I'm using nix-darwin on my macbook with flakes. Sorry in advance if I posted this issue with wrong labels 🤔.

I'm trying to add `fishPlugins.fzf-fish` to my config but it's checkPhase failed because it's missing a dependency `fishtape` for running it's tests.

When I added `fzf-fish` to my [nix configs](https://github.com/onnimonni/dotfiles) like this:
```nix
{pkgs, ...}:
{
  environment.systemPackages = with pkgs; [
    fishPlugins.z
    fishPlugins.bang-bang
    fishPlugins.fzf-fish # Failing plugin here
    fzf
    fishPlugins.forgit
    fishPlugins.hydro
    fishPlugins.grc
    grc
  ]
}
```
I get following error:
```sh
sudo darwin-rebuild switch --flake ~/.dotfiles/
building the system configuration...
warning: Git tree '/Users/onnimonni/.dotfiles' is dirty
error: builder for '/nix/store/mr83l7rd6p3xcz33f9kmxjj556r8gcpf-fishplugin-fzf.fish-10.3.drv' failed with exit code 127;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/im2blkmdh1bs3qa85a212rwnppllbjyp-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Running phase: checkPhase
       > Script started, output file is /dev/null
       > fish: Unknown command: fishtape
       > fish:
       > fishtape tests/*/*.fish
       > ^~~~~~~^
       >
       > Script done, output file is /dev/null
       For full logs, run:
         nix log /nix/store/mr83l7rd6p3xcz33f9kmxjj556r8gcpf-fishplugin-fzf.fish-10.3.drv
error: 1 dependencies of derivation '/nix/store/3xg0hqgd0bxzqm1si3iajx126a3bqhms-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/65pw1am205ffhc4z2597l2if34dshpbr-darwin-system-25.11.e267693.drv' failed to build
```
If I comment out `fishPlugins.fzf-fish` and manually add `fishPlugins.tapefish` and build it once without `fishPlugins.fzf-fish` it **does work succesfully after that**.

I did check the [fzf-fish package source code](https://github.com/NixOS/nixpkgs/blob/7bc0488e1558ff9bd7f527b84e631b04bd63daff/pkgs/shells/fish/plugins/fzf-fish.nix#L36) and it seems to require the tapefish properly.

This is not a huge problem but just a weird build dependency issue

### Steps to reproduce

When I'm trying to reproduce this issue after manually adding the `fishtape` I can't anymore get the same issue
```
$ nix-build '<nixpkgs>' -A fishPlugins.fzf-fish
/nix/store/7w2fmw16s41aav8m4zhzs8p2g1r2kyki-fishplugin-fzf.fish-10.3
```
### Diffoscope log
```console

```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410069
