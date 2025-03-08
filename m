From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/factorio: better support for Factorio mods
Date: Sat, 08 Mar 2025 20:13:32 +0000
Message-ID: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implement better support for Factorio mods.

Currently there is no good way to install mods for a Factorio server. There even isn't a way to disable the builtin mods introduced with Factorio Space Age.

The current plan is to create a Nix channel that contains all mods with their dependencies. Unfortunately this is bound to fail as there is no way curate versions of all mods that would work together. Indeed, the problem that needs to be solved is the problem of general dependency resolution that Nix isn't really suited to handle.

To still be able to install mods for the game, I propose we do what many modern programming languages do: we introduce lock files. I've written a [Factorio Mod Manager](https://github.com/henkkuli/factorio-mod-manager) that does exactly that, and I plan to open another PR for merging that into Nixpkgs.

This PR introduces the support for loading mods from a lock file. While at it, the PR also runs autoformatter with RFC 166, removes the existing stub `factorio-mods` package and allows disabling internal mods.

## Example usage

1. Describe the mods that should be installed in `factorio-mods.txt`:
    ```
    DiscoScience >= 2
    ```
2. Use `fmm update` to generate a lock file:
    ```json
    [
        {
            "name": "DiscoScience",
            "version": "2.0.1",
            "download_url": "/download/DiscoScience/671e62148e2875ce5b1a67b0",
            "file_name": "DiscoScience_2.0.1.zip",
            "sha1": "3542fd4fa3454c5a0eb1753f1b54c2c2f4d60537"
        }
    ]
    ```
3. Prefetch the mods to `/nix/store` using `fmm install --nix-prefetch --username xxx --token yyy`. This is necessary as to donwload the mods, one needs to have a Factorio account.
4. Configure NixOS service to use these mods:
    ```nix
    services.factorio = {
      enable = true;
      mods = pkgs.factorio-utils.modsFromLock ./factorio-mods.lock;
      # Disable some of the extension pack mods
      internalMods.spaceAge = false;
      internalMods.quality = false;
      # ...
    };
    ```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388285
base-commit: 2d9e4457f8e83120c9fdf6f1707ed0bc603e5ac9
