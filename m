From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Tue, 08 Apr 2025 08:27:19 +0000
Message-ID: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most recent [Zoom updates](https://github.com/NixOS/nixpkgs/pull/393649) yield a Zoom package that [fails to function](https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2782940887).  In a nutshell:

*   The `zoom` program is resistant to `patchelf` even in the old version.  [Some trickery with the dynamic elf loader wrapping `zoom` was required to make it work](https://github.com/NixOS/nixpkgs/pull/381281).
*   The new version's `ZoomLauncher` program is now also "unpatchable" and requires the same trickery.
*   The new version's `ZoomWebviewHost` program is now also "unpatchable", but [I failed to fix it even with wrapping with the elf loader, `LD_LIBRARY_PATH`, and argv0 modifications](https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2782940887). Note/Reference: [There has been trouble with `ZoomWebviewHost` in the past](https://github.com/NixOS/nixpkgs/issues/344931), but those lessons didn't help me here.

Maybe there is a way to get Zoom working with `patchelf`/`ld.so`/`LD_LIBRARY_PATH` and similar wrappings, but I ultimatelly failed to discover it.  To me, it seems newer Zoom versions insist quite strongly on an FHS-compatible environment.

So the pull request at hand does that: It wraps zoom with `buildFHSEnv`.  With that change, Zoom works without any additional wrappers or (library) path modifications, so most of the patching code used previously disappears.  Besides:

*   Zoom is updated to the current release (by cherry-picking commits from https://github.com/NixOS/nixpkgs/pull/393649 ).
*   Support for `xdg-desktop-portal` is added, fixing https://github.com/NixOS/nixpkgs/issues/359533 .  This [wasn't possible without the FHS environment](https://github.com/NixOS/nixpkgs/pull/381281#issuecomment-2654701506).  However, [that might improve with an upcoming Zoom release](https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2751724354) (provided that release is usable at all).
*   [The `Exec=` entry in the `.desktop` file is turned into a relative path](https://github.com/NixOS/nixpkgs/issues/308324)
*   Some missing Qt5 libraries are added (discovered with `autoPatchelfHook`).
*   Some `QT5_*` environment variables apparently no longer need to be unset.
*   [Tiny improvements to the test derivation's code](https://github.com/NixOS/nixpkgs/pull/381281#discussion_r1956512725).

Notifying maintainers: @danbst @tadfisher
Notifying @philiptaron per https://github.com/NixOS/nixpkgs/pull/381281#pullrequestreview-2618440109 (thanks again!)

Reference to Zoom meta issue: https://github.com/NixOS/nixpkgs/issues/107495

~~I'm setting this as draft for now as I'm not sure [whether we should wait for the next release](https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2751724354).~~

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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

`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` wants to rebuild 4k packages and was therefore skipped.

**More**: I prepared the following testing environment:

* x86-64
* built the package as is, i.e., without cherry-picking/rebasing the commit(s) somewhere else
* placed the resulting package into `systemPackages` of
    * an existing and up-to-date NixOS 24.11 installation with X11/Plasma5/Pulseaudio
    * an existing and up-to-date NixOS unstable installation with X11/Xfce/Pulseaudio (inside a VirtualBox)
* Login in X11/Plasma5 with PulseAudio

Tested the following functions successfully:

- [x] sidebar loads (albeit empty on my installation, cf. https://github.com/NixOS/nixpkgs/issues/344931 )
- [x] audio is "detected" by zoom: microphone VU-meter shows amplitude (not tested in VirtualBox)
- [x] audio is produced: "Test speaker" generates audible ting-a-ling (not tested in VirtualBox)
- [x] other participant's audio in video conference is audible (not tested in VirtualBox)
- [x] other participants can hear me (not tested in VirtualBox)
- [x] sending camera picture in video conference works
- [x] participant's camera video is received in video conference
- [x] screen sharing sends screen to other participants
- [x] participant's shared screen is displayed
- [x] "Participants" dialog box is shown (cf. https://github.com/NixOS/nixpkgs/pull/116355 )
- [x] reading team chat messages works as expected
- [x] SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual

I did not test the following functions/mechanisms/bindings, but it would probably be good to have them tested:

- [ ] writing team chat messages
- [ ] the sidebar being non-empty
- [ ] `xdg-desktop-portal` (cf. https://github.com/NixOS/nixpkgs/issues/359533 )
- [ ] Pipewire
- [ ] Wayland
- [ ] Darwin

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/397036
base-commit: dab7ae6c0729d752ed5527af3715f21380d0e9be
