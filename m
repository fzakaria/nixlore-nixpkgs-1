From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Sat, 29 Jun 2024 15:15:39 +0000
Message-ID: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

plex-desktop: init at 1.95.3

Based on the [spotify](https://github.com/NixOS/nixpkgs/blob/d0f207da0e472ca4bd1de8e14f827ab92b1fdcd0/pkgs/applications/audio/spotify/linux.nix) derivation which pulls from the snap store. Also borrowed the excellent update script from there as well.

Fixes https://github.com/NixOS/nixpkgs/issues/252131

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Updated TODO for 2024-07-11:

- [ ] Downloads
- [ ] Investigate Plex & Plex,sh processes hang around after closing the app. Other apps do this so this though, so maybe this isn't specific to Plex.

---

Original Post

Tested this on 3 different NixOS systems and everything generally works.

* Gnome (w/ integrated Intel GPU) - everything works & always launches successfully.
* Hyprland (w/ integrated intel GPU) - sometimes fails to launch for an unknown reason. Messing with `QT_QPA_PLATFORM=xcb` generally works.
* Hyprland (w/ Nvidia) - needs [`nvidia-offload`](https://nixos.wiki/wiki/Nvidia) environment variables set (see below). Works flawlessly.
```
export __NV_PRIME_RENDER_OFFLOAD=1
export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
export __GLX_VENDOR_LIBRARY_NAME=nvidia
export __VK_LAYER_NV_optimus=NVIDIA_only
```
The steam derivation provide an `extraEnv` option which seems like a reasonable solution. In my own configuration, I just override those as needed for this one particular machine. This is probably what I'll do unless someone someone has a better suggestion.
```
# Override the package passed to programs.steam.package based on the isNvidia flag in my config.
pkgs.steam-small.override
{
  extraEnv =
    if isNvidia
    then {
       __NV_PRIME_RENDER_OFFLOAD = 1;
       __NV_PRIME_RENDER_OFFLOAD_PROVIDER = "NVIDIA-G0";
       __GLX_VENDOR_LIBRARY_NAME = "nvidia";
       __VK_LAYER_NV_optimus = "NVIDIA_only";
    }
    else {};
};
```
I'd appreciate any feedback on this that would make this launch more reliably.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/323397
base-commit: 63fd15f5e9107849f212a5bd2bdff20545b2c8c0
