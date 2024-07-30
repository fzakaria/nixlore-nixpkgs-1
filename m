From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Tue, 30 Jul 2024 19:51:32 +0000
Message-ID: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `meta.homepage` for nexusmods-app is: [Nexus-Mods/NexusMods.App](https://github.com/Nexus-Mods/NexusMods.App)
- changelog is:
  - https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.5
  - https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.5.1
  - https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.5.2
  - https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.5.3
  - https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.6.0
  - https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.6.1
- Upstream's [contributing guide](https://nexus-mods.github.io/NexusMods.App/developers/Contributing/#for-package-maintainers) for package maintainers

## Notes for end-users

> [!CAUTION]
> Before upgrading to a new version of `nexusmods-app` you will **need a fresh start**.
> If you have configuration leftover from an old version, the updated app will crash.
>
> See upstream's guide on [how to uninstall the app](https://nexus-mods.github.io/NexusMods.App/users/Uninstall/).

> [!TIP]
> You can reset all modded games and wipe your nexusmods-app config using:
> ```
> NexusMods.App uninstall-app
> ```
> - This should be done **before** updating the app.
> - **Be careful**: There's no way to recover a wiped config!

> [!TIP]
> You may also need to remove old desktop entries to avoid other issues:
> ```
> rm ~/.local/share/applications/com.nexusmods.app.desktop
> ```
## Description of changes

This PR updates to the latest version, 0.6.1.

~~This is WIP and still has a few issues to resolve (**help needed**):~~ Most issues are now resolved, just needs some cleanup and polish:
- [x] Ability to launch GUI
  - Attempting to launch the GUI crashes with no output
  - but does produce log files
  - Fixed by #340493
    Upstream fix https://github.com/AvaloniaUI/Avalonia/pull/16835
- [x] Fix running the tests
  - Tests fail to use the nixpkgs installed 7zip exe
    Upstream issue https://github.com/Nexus-Mods/NexusMods.App/issues/1836
  - Fixed by including patches from
    https://github.com/Nexus-Mods/NexusMods.App/pull/1919
  - Also needed to add `_7zz` to `nativeCheckInputs`
- [x] Patch and copy the `.desktop` files
  - [ ] WIP: tidy up implementation
- [ ] Check all dependencies are still needed (i.e. desktop-file-utils)
- [ ] Check DefinedConstants is working
  - Do they need to be set in testProps as well as buildProps?
- [x] #318567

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

cc @l0b0 @corngood @NickCao @GGG-KILLER @erri120

Closes #318647
Closes #329592
Related #321405
Related #317852

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/331150
base-commit: 7205e5d9c173a2549e95f65e0619a24b8c7adc14
