From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Consistently condition merge-dependent workflows
Date: Wed, 11 Dec 2024 20:01:46 +0000
Message-ID: <364338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364338
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this, PRs with conflicts would cause some workflows to fail (e.g. [here](https://github.com/NixOS/nixpkgs/actions/runs/12283869829/job/34278319296)), because they tried to fetch the [test merge commit](https://docs.github.com/en/rest/guides/using-the-rest-api-to-interact-with-your-git-database?apiVersion=2022-11-28#checking-mergeability-of-pull-requests), which doesn't exist when there's a conflict.

![2024-12-11_20-56](https://github.com/user-attachments/assets/7a3e9ee0-da98-4e96-a716-31b32b6b0627)

This PR fixes that by using the reusable `get-merge-commit` workflow introduced in https://github.com/NixOS/nixpkgs/pull/361494 for all workflows that depend on a successful merge.

Furthermore, a second commit also makes all the merge commit conditionals consistent.

## Things done
- [x] Tested: https://github.com/tweag/nixpkgs/pull/107?new_mergebox=true

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/364338
base-commit: 27f87b72bde008219997d57f3e481acc45b3d635
