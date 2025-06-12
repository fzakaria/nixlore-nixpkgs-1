From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nexusmods-app: 0.11.3 -> 0.12.3
Date: Thu, 12 Jun 2025 00:34:23 +0000
Message-ID: <416002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416002
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump version: 0.11.3 → 0.12.3
  - [Upstream changelog][changelog]
- [Previous update PR](https://github.com/NixOS/nixpkgs/pull/409206)

Needed to patch [a test](https://github.com/Nexus-Mods/NexusMods.App/blob/v0.12.3/tests/NexusMods.Telemetry.Tests/TrackingDataSenderTests.cs#L52) that hard-codes the version as part of its "expected" string. It sounds like upstream's CI uses `--property:Version=0.0.1` for dev builds. Discussed with @Sewer56, and it should be a quick fix to update the test upstream.

## Notes for end-users

> [!NOTE]
> Since 0.8.2, all games except Stardew Valley have been moved behind the "Unsupported Games" flag in Settings. If you were modding any other games in a previous release, you will need to enable this option to continue managing your mods.
>
> Since 0.10.2, Cyberpunk 2077 is also "supported".

> [!TIP]
> When upgrading from version 0.7.0 or newer, it _should_ be safe to upgrade **without** resetting/uninstalling.

> [!CAUTION]
> When upgrading from a **version older than 0.7.0**, you will need a fresh start.
> If you have configuration leftover from an old version, the updated app will crash.
>
> See upstream's guide on [how to uninstall the app](https://nexus-mods.github.io/NexusMods.App/users/Uninstall).

Resetting tips

You can reset all modded games and wipe your nexusmods-app config using:
```
NexusMods.App uninstall-app
```
- This should be done **before** updating the app.
- **Be careful**: There's no way to recover a wiped config!

If you've run the appimage version from upstream, or a pre-0.6 nixpkgs version, you may also need to remove old desktop entries to avoid other issues:
```
rm ~/.local/share/applications/com.nexusmods.app.desktop
```
> [!CAUTION]
> Known issues are listed in the [changelog], but include:
>
> * When deleting a mod from the Library, the confirmation pop-up will not correctly show which collections depend on that mod.
> * Collection success ratings will sometimes not match what is shown on the website.
> * The app will attempt to run the REDmod.exe even if it is not installed, resulting in an error message.
> * The sort order for some columns does not work as expected.
> * The game version is not checked when adding a collection, meaning you can install outdated mods without being warned.
> * The table header sorting and active tab states are not saved and are reset each time the view is loaded.

[changelog]: https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.12.3

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested, as applicable:
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416002
base-commit: e25f0bd88f12bcc962b7ac861d070ac211232027
