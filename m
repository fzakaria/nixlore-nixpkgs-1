From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] retroshare: 0.6.6 -> 0.6.7.2, split into retroshare-service and retroshare-gui
Date: Mon, 08 Jan 2024 02:09:30 +0000
Message-ID: <279489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279489
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR updates and cleans up the retroshare package.

Additionally it splits the two main programs off into `retroshare-service` a headless retroshare node and `retroshare-gui` for the qt5 app. These two applications use different build systems.

accordin to upstream libretroshare is not yet suitable to be built separately and used as a standalone library, so it is not split off into it's own package yet.

I've also taken the liberty to convert an alias from before 2016 to a throw, so we can remove it soon.

The fetcher downloads a lot of very old commits of some deps via `fetchSubmodules`, but that is the status quo, this package bump does not change anything regarding how this is handled.
Most of the submodules are retroshare specific, but there are a few that aren't:

* i2p/libsam3
  * This uses a custom patch not yet merged upstream
  * Not in nixpkgs
  * Can and is disabled by build flags because it is broken
* commonmark/cmark
  * Not actually used by default
* mapbox/jni.hpp
  * Fork for retroshare
  * only used on android (I believe)
  * Not in nixpkgs
* Tencent/rapidjson
  * Not used, system rapidjson is prefered
  * in nixpkgs
* Corvusoft/restbed
  * Unfortunately this seems to be used,
  * Not in nixpkgs
  * Can be turned off with a compile flag (json-api/webui)
* truvorskameikin/udp-discovery-cpp
  * Unfortunately this is used
  * Not in nixpkgs
  * Can be turned off by `RS_BRODCAST_DISCOVERY=OFF`

I think it makes sense to largely keep it like this for now, but If we want to be extra sure we could delete most of the in a `postPatch` or similar

## TODO:

While the package is good for use/testing there are a few things left on the table

* [ ] Fix darwin build
* [ ] Write release notes
* [ ] Investigate why deep-search build options are off by default
* [ ] Investigate if `rs_use_native_dialogs` shoud be on
* [ ] Investigate building plugins
* [ ] Decide if `retroshare-gui` should ship with json api enabled in the build by default
  * Mostly needed for webui
  * The webui is not built properly in `gui`
  * Not automatically set to the right path so can't be easily enabled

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279489
base-commit: 1b5f3af7041f8815599a6ee2334b53bc9863cae2
