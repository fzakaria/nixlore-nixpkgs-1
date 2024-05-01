From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Wed, 01 May 2024 23:51:57 +0000
Message-ID: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This package hasn't been updated for 3 years, and all commits since are either treewide changes or people removing themselves as a maintainer.

In that time, there have been 4 major releases. This PR catches up on the following updates:

- [Simutrans 122.0](https://forum.simutrans.com/index.php/topic,20389.0.html)
- [Simutrans 123.0](https://forum.simutrans.com/index.php/topic,21289.0.html)
- [Simutrans 123.0.1](https://forum.simutrans.com/index.php/topic,21377.0.html)
- [Simutrans 124.0](https://forum.simutrans.com/index.php/topic,22946.0.html) (current version)

These updates bring internal engine changes, the most important of which for my use cases is a simplified backend choice. There are only a couple now, and we're using `sdl2` (the previous `sdl` backend is no longer supported)

I've also updated PakSets to their latest versions and briefly tested that the game works. For the reviewer who may not be experienced with Simutrans, a PakSet is basically a collection of assets. The `simutrans` executable is just a game engine, really. You need a PakSet to play the game, that's why they are packaged with it. Along with updating PakSets, i've also added several new PakSets, most importantly the ones from the in-game installer which has been introduced in 123.0.1, from my understanding. I'll get to that in a moment, but first some other changes:

I've cleaned up a lot of the package, among other things now fetching the source code from Subversion instead of SourceForge. I've talked to the Simutrans team on Discord, where they told me that Subversion is preferred over all other methods (it is also the source of truth; the actual dev repo).

Additionally, i'm passing `-DREVISION` into the build config, which previously was just unset in the game. From my understanding, this needs to be set for online play to work. So, i guess all previous versions of this package in nixpkgs just don't work online? I haven't been able to test them, because i use Wayland without XWayland, and SDL2 is necessary for Wayland support. By the way, it works basically flawlessly on Wayland. At least, from a quick glance without having played it, it looks fine.

I feel it may be relevant that i'm not exactly a long-time Simutrans player or anything. I just saw the trailer this week on YouTube, and figured "what the heck", and thought i'd try it. Then, i saw that the nixpkgs version is horribly out of date and doesn't even work on my system (Wayland moment), so i figured i'd update it. At a certain point, i became familiar enough with the codebase that i thought i might as well adopt the package entirely.

I am yet to actually play the game at all. So i may turn out to be somewhat uninterested in the game itself. Only time will tell. But i've added myself as a maintainer for now because i plan to, at the very least, update it to 124.0 and then we'll see if i still care or not.

Despite this, i'm somewhat familiar with at least some parts of the codebase. ~~I wrote the patch i've applied to the package, because i realized that the Install button can't possibly work on NixOS~~ (now obsolete in 124.0 which has much better support for it to begin with). I've documented a lot of this in code comments, along with other processes like how to find the revision number, where to source the paksets, how to name them, etc. ~~As such, i won't cover why in this PR body, but given that the Install button doesn't work, i've opted to remove it entirely (actually just hiding it; along with a more subtle change to not affect the layout). I've deemed this to be okay, given that in the same move,~~ i've also added all of the PakSets that the game would try to download anyways. All of them are included.

And finally, i've tried to mostly avoid changing any outwards-facing interfaces. I have, however, taken the liberty to revamp how the paksets are specified. The final `simutrans` package is now overridable, and you can pass it a list of PakSets. This allows a user to easily package their own, and add them, without needing to merge those changes into nixpkgs. This is a breaking change, but i figured it's fine since [i found exactly 0 uses of `config.simutrans.paksets` across GitHub](https://github.com/search?q=%2Fsimutrans%5C.paksets%2F&type=code). Addiitonally, the default set of PakSets is now all of them, rather than the seemingly arbitrary choices we previously had.

I'd like to see input on the following matters before this PR is merged, though:
- What is `simutrans_binaries` doing? Why is it named so differently from everything else? \
  [No other packages are named `_binaries`](https://search.nixos.org/packages?channel=unstable&query=_binaries), but it's [common to see `-unwrapped`](https://search.nixos.org/packages?channel=unstable&query=-unwrapped). I want to rename it, but i'm not sure that's a great idea, or necessary?
- ~~Do we add additional compile flags? I'm not sure, but i notice e.g. [`USE_UPNP`](https://github.com/simutrans/simutrans/blob/ef1c33d800952bafaedbbf2012fba2decbc51513/config.template#L42-L43) should probably be enabled? I haven't enabled anything besides `FLAGS := -DREVISON` because the previous package didn't.~~ (now  resolved by myself; the Simutrans team referred me to the wiki which clarifies these matters)

---

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308395
base-commit: 8b0ce5c691507c031ac84575f2368665ecef3c27
