From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Improve PR merge check for CI
Date: Thu, 10 Oct 2024 19:15:41 +0000
Message-ID: <347786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347786
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs-vet workflow has been using a script to check whether the PR to check is mergeable and abort the check if it's not. This PR improves the script by:
- Making it reusable for other workflows. It can be used for any workflow checking out the PR really.
- Handle PRs that are not open anymore, fixing [this kind of misleading error](https://github.com/NixOS/nixpkgs/actions/runs/11279197077/job/31369348101#step:2:59):
  ```
  Checking whether the pull request can be merged
  GitHub is still computing whether this PR can be merged, waiting 5 seconds before trying again (4 retries left)
  [...]
  GitHub is still computing whether this PR can be merged, waiting 80 seconds before trying again (0 retries left)
  Checking whether the pull request can be merged
  Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com/
  ```
- Write some documentation for this script and how it can be used in workflows

### Things done

- [x] Tested that it works: https://github.com/tweag/nixpkgs/actions/runs/11280488261/job/31373578194?pr=97
- [x] Tested that it detects closed PRs: https://github.com/tweag/nixpkgs/actions/runs/11280512693/job/31373655841

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/347786
base-commit: 25e734dcbe90ede3d2212a410283439462b0ee64
