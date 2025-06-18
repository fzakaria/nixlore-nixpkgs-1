From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Wed, 18 Jun 2025 20:56:14 +0000
Message-ID: <417957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a `PR / required to merge` job, which:
- is skipped when Check / Lint / Eval / Build all succeed,
- fails when any of them fail.

Once merged, this job can be used for the "Required Status Checks" branch protection rule. Once we enable that, merging PRs will only be possible when CI succeeds.

Before adding this job, I restructed the PR workflow slightly: Labels and Reviewers were previously part of Eval, but that would make them required as well. By moving them up into the PR workflow, they can be optional for the `required` job. They don't really need to block a merge.

While doing that, I also fixed the merge commit inconsistencies described in https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2888568813.

Roadmap to Required Status Checks:
- [x] Review, approve, merge this PR
- [ ] Optional: Wait a while, so that the required job has made its way into a few more PRs.
- [ ] Enable the branch protection rule. See https://github.com/NixOS/org/issues/130

I'm not sure if we need to wait and if yes, how long, before enabling the checks. Every PR that ran its CI the last time before the merge of this PR, will be blocked from merging until CI is triggered again.

Note: Any discussion around *if and how to implement the branch protection rules* is better placed in https://github.com/NixOS/org/issues/130.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417957
base-commit: 618b6dbfc21097d3101f3fc23e6597a2621eb04e
