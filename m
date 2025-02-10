From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Full treewide Nix format and enforcement [skip treewide]
Date: Mon, 10 Feb 2025 20:46:50 +0000
Message-ID: <380990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380990
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
> A merge party for final review and merge will be held on 2025-04-01 ~19:00~ 20:00 CEST in [this Jitsi](https://meet.zrh.init7.net/nix-formatting), anybody is free to join! :tada:
> 
> See https://discourse.nixos.org/t/nix-formatting-team-full-nixpkgs-reformat/61867 for more info

This is a huge step towards the full implementation of NixOS/rfcs#166 (ref https://github.com/NixOS/nixfmt/issues/153)! Highlights:
- You can now regularly run `treefmt` inside `nix-shell`/`nix develop` or `nix fmt` to get the right formatting on all files, no more "these particular files need to be formatted"
- You can even hook up your editor's to run `nixfmt` on auto-save or set up a pre commit hook to run `treefmt`
- CI will enforce this on all PRs going forward, ensuring that from now on, all Nix files consistently use the same formatting

This PR _will_ lead to merge conflicts for a number of PRs, up to an estimated ~1100 (~33%) among the PRs with activity in the past 2 months, but that should be lower than what it would be without the previous partial reformat (https://github.com/NixOS/nixpkgs/pull/322537).

Merge conflicts caused by this commit can now also automatically be resolved while rebasing using the [auto-rebase script](https://github.com/NixOS/nixpkgs/tree/8616af08d915377bd930395f3b700a0e93d08728/maintainers/scripts/auto-rebase).

This PR should be reviewed and approved by the @NixOS/nix-formatting team.
## Things done
- [x] Tested `treefmt` in `nix-shell`/`nix develop`
- [x] Tested `nix fmt`
- [x] Update/add docs
- [x] Do the treewide reformat (but needs constant updating as master gets updated)
- [x] Added the reformat commit to `.git-blame-ignore-revs` (also needs constant updating)
  - [x] Check that the auto-rebase script works
  - [x] Check that GitHub ignores the commit (it's highlighted in bold red, a bad sign.. Edit: All good: https://github.com/Nixinova/NovaGrammars/pull/11)
- [x] Tested the GHA workflow to check Nix formatting: https://github.com/tweag/nixpkgs/pull/109
- [x] Investigated the causes for the [changed paths](https://github.com/NixOS/nixpkgs/actions/runs/13293497183?pr=380990#summary-37120020657)
  - Nothing problematic, but I opened https://github.com/NixOS/nixpkgs/pull/382880 for a small orthogonal improvement
- [x] Confirm it uses the latest treefmt version (relates to https://github.com/NixOS/nixpkgs/pull/387745)
- [x] Make sure the entire tree gets formatted, even if the commands are run in subdirectories
- [x] Prepare tooling to help with automated conflict resolution
  - [x] Implement https://github.com/NixOS/nixfmt/pull/277 -> https://github.com/NixOS/nixfmt/pull/283
  - [x] Update `pkgs.nixfmt-rfc-style` to include the above: https://github.com/NixOS/nixpkgs/pull/387047
  - [x] Update CI's nixfmt version: https://github.com/NixOS/nixpkgs/pull/389635
- [x] Create an issue to describe how to resolve merge conflicts, pin it: https://github.com/NixOS/nixpkgs/issues/395247
- [x] Announce it on Discourse: https://discourse.nixos.org/t/nix-formatting-team-full-nixpkgs-reformat/61867
- [x] Prepare for 24.11 backport: https://github.com/NixOS/nixpkgs/pull/395018
- [x] Make sure staging isn't a problem: Merging will give conflicts, so needs to be done manually, but should be easy with the [mergetool](https://github.com/NixOS/nixfmt?tab=readme-ov-file#git-mergetool) followed by a `treefmt` as an extra check.

Potential follow-up: There are cases where [new files could be committed with the wrong formatting](https://github.com/NixOS/nixpkgs/issues/322520#issuecomment-2576284686). If this becomes a sufficiently annoying problem, we should have some automation to automatically fix this. But let's see about that when we get there.

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380990
base-commit: 02b2743b6a95c8c9aab0782e6166572ada51acc8
