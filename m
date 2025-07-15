From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 14:25:03 +0000
Message-ID: <425449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns the check-cherry-pick script into a github-script based JavaScript program. This makes it much easier to extend to check [reverts](https://github.com/NixOS/nixpkgs/pull/422793#discussion_r2188132681) or [merge commits](https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3064099460) later on.

Also, this is much faster in the case when a commit hash can't be found in any pickable branch. Previously, the job would have to run for a few minutes, going through all relevant git branches locally to check for the commit. Now, this is done through a single API call. Granted.. this uses an undocumented API, which is only used by GitHub's UI. But it works - and I think the performance improvement is worth it.

## Things done

- [x] Tested locally.
- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425449
base-commit: 867ef000a6d1594b0ff80d973084fc2773a6646c
