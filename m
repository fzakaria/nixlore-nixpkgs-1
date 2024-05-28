From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reformat Nixpkgs
Date: Tue, 28 May 2024 18:51:57 +0000
Message-ID: <322520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent [python reformatting](https://github.com/NixOS/nixpkgs/pull/313628) has shown that people are eager to have a uniform style already. Even though nixfmt isn't fully stable yet, we can already go ahead and use it to reformat all of Nixpkgs. With future nixfmt changes it can be reformatted again.

- [x] `shell.nix`/direnv integration: https://github.com/NixOS/nixpkgs/pull/322512
- [x] Make sure `--verify` succeeds: https://github.com/NixOS/nixfmt/pull/215
- [x] Change the [workflow](https://github.com/NixOS/nixpkgs/blob/00c6ea77876ec17ffd74e0f733262071b5910cdc/.github/workflows/check-nix-format.yml) to only enforce formatting of new/changed files, and do the first formatting pass
  - This prevents the problem of breaking master when merging an older PR that introduces a new files and succeeded CI from before the formatting was enforced by CI
  - https://github.com/NixOS/nixpkgs/pull/326407
- [ ] Fix https://github.com/NixOS/nixpkgs/issues/301014
- [x] Wait until after the current release, minimise the number of conflicts (by picking a time with minimal open PRs)
- <s>[ ] Have better integration</s>
  - <s>Make `treefmt`, `nix fmt` work
  - Fix https://github.com/NixOS/nixfmt/issues/151 beforehand</s>
  - We don't need this for now, see https://github.com/NixOS/nixpkgs/pull/325575#pullrequestreview-2163877216
- <s>[ ] Have an easy maintainer script to rebase PRs with formatting: https://github.com/NixOS/nixfmt/issues/159</s>
  Not a blocker
- [x] Open an issue/discourse post with information on the nixfmt reformatting
- [x] Format all actively developed branches (master, release-*, staging-*? (ask staging maintainers)) at the same time to avoid all backporting problems
- <s>[ ] Figure out how to do future reformats and nixfmt updates (pin it, probably separately from the main package)</s>
  Not a blocker
- <s>[ ] Make sure there's no problems with generated files</s>

  CI will complain when they get updated without being formatted, which gives a good signal to the PR author that they need to either manually format, or implement the formatting in the generator

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322520
