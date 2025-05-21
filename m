From: "Quipyowert2" <Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.lizard: Update Lizard to fix test failures
Date: Wed, 21 May 2025 04:02:04 +0000
Message-ID: <409278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409278
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated lizard to fix test failures when installing it in NixOS. The initial test failure was because assertRegexpMatches had been renamed to assertRegex in unittest in Python 3.2. This problem was fixed by [lizard commit f44f796](https://github.com/terryyin/lizard/commit/f44f796), but 1.17.10 does not include this fix. After updating lizard, there was an import error because `pygments` was missing, which is required for Erlang support. The third test failure, involving gitignore, was because lizard needs `pathspec` package to follow .gitignore rules.

After applying these two commits, the Lizard test suite passes with Python 3.12.8 and NixOS 24.11 on x86_64 in WSL2 on Windows 10.

The reason I was trying to install Lizard was because C++ Advanced Lint extension for VSCode can use it to check code quality.

[Test failures before applying or partially applying this PR](https://gist.github.com/Quipyowert2/c7fed24da512bebf2bd272b2c902f2fb)

 NixOS configuration /etc/nixos/configuration.nix
```
# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL

{ config, lib, pkgs, ... }:

{
  imports = [
    # include NixOS-WSL modules
    <nixos-wsl/modules>
  ];

  wsl.enable = true;
  wsl.defaultUser = "nixos";

  wsl.docker-desktop.enable = true;
  users.users.nixos.extraGroups = [ "docker" ];
#  virtualisation.docker.enable = true;

  programs.nix-ld.enable = true;

  programs.nix-ld.libraries = with pkgs; [
    #trying to get VSCode working...
    # Add any missing dynamic libraries for unpackaged programs

    # here, NOT in environment.systemPackages

  ];

  environment.systemPackages = [
  # Install the manuals
     pkgs.man-pages pkgs.man-pages-posix
     #Fuzzing
     pkgs.aflplusplus
     #Compiling
     pkgs.cmake
     pkgs.gcc14
     pkgs.clang
     pkgs.gdb
     pkgs.rr
     pkgs.gnumake
     pkgs.git
     #possibly required for building perl?
     pkgs.libxcrypt
     # to get Lua to run faster
     pkgs.luajit
     pkgs.meld
     pkgs.neovim
     pkgs.neovim-qt
     pkgs.ninja # Development
     pkgs.nix-index

     # Programming languages
     pkgs.python312 #3.14 does not have a distutils Nix package yet.
     pkgs.ruby
     pkgs.rustup

     pkgs.SDL2
     pkgs.SDL2_image
     pkgs.SDL2_mixer
     pkgs.SDL2_net
     pkgs.SDL2_ttf
     pkgs.silver-searcher #Quick string searcher
     pkgs.valgrind # Memory leaks
     pkgs.wget

     #Static analysis
     #lizard package currently does not pass unit tests, so it is commented out
     #pkgs.python312Packages.lizard
     pkgs.flawfinder
  ];
  documentation.dev.enable = true;

  fonts = {
    enableDefaultPackages = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
```
TODO:
- [ ] Should Erlang support be an optional dependency?
- [ ] Somehow get nixpkgs-review to work, it ate all the RAM available to WSL2, which then became unresponsive.

Note: I had to write the PR description again because pasting in the entire test failure log exceeded 65k characters, so I have put it in a gist.

nixos-version: `24.11.717837.a39ed32a651f (Vicuna)`

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409278
base-commit: efb042f57e423bccbd027fcd389b71e81b6c5a5d
