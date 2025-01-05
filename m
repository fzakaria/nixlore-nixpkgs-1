From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Sun, 05 Jan 2025 08:10:05 +0000
Message-ID: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Celeste, a 2D platformer game about climing a mountain.

One needs to obtain the source by purchasing and downloading from itch.io, which is a zip file that contains the installation dir structure at top level. Alternatively, you can use `overrideSrc` to override it, in case the source you got is different from that from itch.io in terms of hash but can just work fine anyway (e.g. ripped from CD, removing DRM from the Steam version, pirated copy, etc).

Install with Everest (the mod loader) by overriding `everest`, which is expected to be a derivation. You can use `celestegame.passthru.everest` or `celestegame.passthru.everest-bin`. The bin package is there because I failed to package from source at first. It will be deleted if there is no good reason to keep it. ~~Currently the source of the bin package is from the Azure pipeline build of my PR to the upstream, which is only kept for 10 days.~~ I can use the build of the main branch now because EverestAPI/Everest#871 was merged.

Installing mods requires putting them (zip files) in the `Mods` dir in the game installation dir, which is read-only. To work around this, one needs to override the `writableDir` argument to provide a writable path. All things in the game installation dir that needs writability are symlinked to the path provided by `writableDir`.

One can manage mods using Olympus by adding the game installation path as a game installation in Olympus. If Olympus is installed by using the one packaged in #309327, it can launch manage mods just fine with this installation. However, because the install path is in nix store and subject to frequent change, one has to often update the path in Olympus. For convenience, one can override the `gameDir` argument to make it automatically symlinked to the new installation when the new one launches.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/371078
base-commit: d07d03d0bbe235eb05a30ecbe95ce8ca994cb1aa
