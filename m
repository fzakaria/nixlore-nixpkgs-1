From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to resolve formatting-related conflicts
Date: Tue, 01 Apr 2025 18:28:46 +0000
Message-ID: <395247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395247
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/380990 (and https://github.com/NixOS/nixpkgs/pull/395018 on the release branch), there will be a lot of merge conflicts related to formatting (see [the announcement](https://discourse.nixos.org/t/nix-formatting-team-full-nixpkgs-reformat/61867) for more context). Here are the options for resolving them more easily

### Method 1: Auto-rebase script

You can use the new [auto-rebase script](https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts/auto-rebase). This takes some time to run (especially if you have a lot of commits in your PR), but should take care of rebasing the current branch while automatically resolving any merge conflicts caused by the full Nixpkgs reformat:
```
git fetch upstream
maintainers/scripts/auto-rebase/run.sh upstream/master
```
### Method 2: `git mergetool`

> [!warning]
> This method has a bug (see https://github.com/NixOS/nixfmt/pull/291 for the fix, though it will take some time for it to be propagated) that can affect merge correctness. As such, it is not recommended right now. If you use it regardless, make sure to double-check the result for correctness.

Instructions
Nixfmt newly provides a mode usable by [`git mergetool`](https://git-scm.com/docs/git-mergetool) that is faster and more general than the above, and allows resolving almost all formatting-related conflicts automatically.
There's [more extensive docs](https://github.com/NixOS/nixfmt?tab=readme-ov-file#git-mergetool), but the most basic way to use it is as follows:
```
# Run these once:
git config mergetool.nixfmt.cmd 'nixfmt --mergetool "$BASE" "$LOCAL" "$REMOTE" "$MERGED"'
git config mergetool.nixfmt.trustExitCode true

# Run these to rebase:
git rebase master
git mergetool -t nixfmt .
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395247
