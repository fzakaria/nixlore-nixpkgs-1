From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] workflows/labels: various fixes
Date: Fri, 20 Jun 2025 19:10:32 +0000
Message-ID: <418504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A collection of fixes for the labels workflow. I took the first 3 commits out of #417916, because that PR is likely open for a bit longer with the bigger refactor and the change about first-time contributor labels.

- Fixed the `rebuild-xxx-stdenv` labels, which were not set since December, aka since the OfBorg migration.
- Fixed a theoretical race condition after we introduced the bottleneck throttling.
- Lowered the API call reservoir to 500. I did not go to 250 as mentioned in https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2981033239, because after looking at the data since yesterday, I think we peaked at around 200 API requests for labeling over an hour. Given that the job would become heavily throttled once it hits empties the tank, I'd rather have a bit more room. We can still test with confidence, because not every hour hits the total peak of 3.5k - some are only at 1.5k at the end. So we can estimate from the ~2nd to last Labels run how "busy" this run was, and then manually trigger a *big* run, which should hit the 500 to test. Without any risk to hit the 5k limit.

Two more commits on top:
- Run the full PR workflow in `pull_request` when labels.yml is changed as well. This was an oversight when we moved labels into the PR workflow. This will prevent basic syntax errors like we had one recently making it through to master.
- Fix labeling on older PRs, before the Eval->PR change. An example can be seen in #416459, where we had 4 approvals in a row... but the approvals label not being picked up until the force push 2 days later. The labels workflow needs to look for both `pr.yml` and `eval.yml`.

The last fix also means we'll need to run the labeling backwards for a few days - which would be a great test for the throttling. So once we merge that, I would try this carefully.

## Things done

- [x] Tested in my fork (except for the last commit, because I don't have old eval runs...)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/418504
base-commit: 26c8e991fd24e8a3347f2b96d275228534a35f1b
