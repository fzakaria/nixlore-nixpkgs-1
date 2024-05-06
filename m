From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] pkgs/development/libraries: Fix some unstableGitUpdater users
Date: Mon, 06 May 2024 22:10:29 +0000
Message-ID: <309659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309659
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

#280501 now makes `unstableGitUpdater` produce versions that match our desired unstable version schema. Start fixing the versions of packages that use it, and their `unstableGitUpdater` arguments as needed.

Tackling `pkgs/development/libraries` here. The only directory left after this from the initial treewide PR is `pkgs/development/libraries`, where I expect the amount of rebuilds to shoot up abit. Checked running the update script of everything, which results in either the same version & revs as corrected here, or newer versions.

The review shell wouldn't get built properly:
```
error: The store path /nix/store/b8v5azw991mibnqirpq44jzn2mig2jgr-update-python-libraries is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/62vdaz1lphcpz98192ljywh8s9dknq4m-builder.pl line 122.
error: builder for '/nix/store/gkbj8ailg3zrvsfkknjw1d2j3y0hmnd2-env.drv' failed with exit code 2;
```
But running it with `--no-shell --print-result` shows the results just fine:

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  152 packages built:

- appvm
- attic-client
- attic-server
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin ,cachix.doc)
- cegui
- colmena
- common-updater-scripts
- crate2nix
- crossguid
- crystal2nix
- dep2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gl3w
- gnome-connections
- gtk-frdp
- harmonia
- hax11
- hax11.doc
- hci
- hercules-ci-agent
- hercules-ci-agent.data
- home-manager
- hydra_unstable
- libcxxrt
- libnixxml
- libsegfault
- libvgm
- libvgm.dev
- libz
- libz.dev
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- minilibx
- minilibx.dev
- minilibx.man
- mmlgui
- nil
- nim_lk
- niv (niv.bin ,niv.data)
- nix (nixVersions.nix_2_18)
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-eval-jobs
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-serve-ng
- nix-simple-deploy
- nix-template
- nix-unit
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.debug (nixVersions.nix_2_18.debug)
- nix.dev (nixVersions.nix_2_18.dev)
- nix.doc (nixVersions.nix_2_18.doc)
- nix.man (nixVersions.nix_2_18.man)
- nixStatic
- nixStatic.dev
- nixVersions.git
- nixVersions.git.debug
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest
- nixVersions.latest.debug
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man
- nixVersions.nix_2_19
- nixVersions.nix_2_19.debug
- nixVersions.nix_2_19.dev
- nixVersions.nix_2_19.doc
- nixVersions.nix_2_19.man
- nixVersions.nix_2_20
- nixVersions.nix_2_20.debug
- nixVersions.nix_2_20.dev
- nixVersions.nix_2_20.doc
- nixVersions.nix_2_20.man
- nixVersions.nix_2_21
- nixVersions.nix_2_21.debug
- nixVersions.nix_2_21.dev
- nixVersions.nix_2_21.doc
- nixVersions.nix_2_21.man
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-hammering
- nixpkgs-review
- nixpkgs-review.dist
- node2nix
- npins
- nuget-to-nix
- nurl
- nvfetcher
- opendungeons
- outline
- prefetch-yarn-deps
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- rapidcheck
- rapidcheck.dev
- sbomnix
- sbomnix.dist
- sonic-pi
- swiftpm2nix
- terranix
- update-nix-fetchgit
- update-python-libraries
- vgmplay-libvgm
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- yarn2nix
- zon2nix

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309659
base-commit: e1b75a40d9c4693d36f05127e474e65cbcfa78bf
