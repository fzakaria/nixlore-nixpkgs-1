From: "calthejuggler" <calthejuggler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obs-studio-plugins.obs-livesplit-one: 0.4.1 -> 0.5.3
Date: Sat, 12 Dec 2026 11:10:31 +0000
Message-ID: <601252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601252
X-GitHub-Login: calthejuggler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212111031.gBGphhjQOYme-5M-Q5Pln0u3iBvyP6noYR_mmD-jGj4@z>

Hello there! Long-time NixOS-er, first-time nixpkgs contributor.

I've been building an autosplitting tool for speedrunning Super Mario 64 on Linux with OBS, and I realised the version of LiveSplit One that is packaged in nixpkgs-unstable has a bug in it where autosplitting settings are not saved between openings of OBS. I had a look, and realise that the version is also quite old. There was a bot opened PR (#461113) opened in November 2025, but it was closed a few days ago (crazy timing! :sweat_smile:). There is also #503182 which bumps this to an old version, as well as some other plugins. I have not tested those (or have need for them), so I have not included them in this PR.

Note, Claude Opus 5.5 helped me to find and implement this version bump, but this PR is my responsibility - any questions or comments on it will be thought about, and responded to, by me :slightly_smiling_face:

As well as the version bump, between `0.4.1` and `0.5.x` LiveSplit One changed from using `ring` for TLS to `aws-lc-rs`, and since #537108, the package needs to provide `aws-lc` itself, otherwise the build fails with "requires a system-installed AWS-LC, but none was found". The aforementioned bot PR didn't need to include `aws-lc` because it came before the Rust libs change.

To test it, I built it on my NixOS machine - both with my system's 26.05 version of OBS (32), as well as `master`'s version (33). I loaded the plugin into OBS, ran an auto splitter through the process of starting, splitting, resetting the emulator etc. With the autosplit settings now being saved between restarts of OBS.

Please let me know if you have any questions/queries/changes to request. I will be happy to make them.

Thanks!

Changelog: https://github.com/LiveSplit/obs-livesplit-one/releases/tag/v0.5.3
Diff: https://github.com/LiveSplit/obs-livesplit-one/compare/v0.4.1...v0.5.3
Assisted-by: Claude Code (claude-opus-5-5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601252
base-commit: 136cdd50224e5d0b1ee939034a369ac37546396a
