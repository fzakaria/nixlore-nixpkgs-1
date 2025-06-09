From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows/labels: manage approval labels
Date: Mon, 09 Jun 2025 10:46:43 +0000
Message-ID: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the `labels` workflow to manage the `12.approvals: ?` and `12.approved-by: package-maintainer` labels. Two challenges had to be solved for that:
- The `pull_request_review` events run without permissions. We noticed this in #413256 already and I summarized it in https://github.com/NixOS/nixpkgs/issues/307917#issuecomment-2954097889 as well.
- We need eval results (package maintainers) to match them with the approved reviews.

The missing permissions are solved by running the labels workflow on `workflow_run` - which triggers on completion of a no-op `pull_request_review` workflow. This also allows us to bring back #413256, so did that in the first commit, verifying the approach.

To get the eval results, the label workflow is now run *after* Eval as a reusable workflow. This means labeling will happen with a delay, compared to the status-quo, but I don't see this as a problem. The labels workflow is triggered after Eval and after any approval or dismissal of reviews.

Currently, the approach to count approvals is based on pure number of approved reviews, *without* taking "push after review" as invalidation into account. I think the status-quo, automated (?) by @wegank, is different though. I assume we'll want that behavior and we should implement it as a **branch protection rule**, which reads:

> Dismiss stale pull request approvals when new commits are pushed
> New, reviewable commits pushed will dismiss previous pull request review approvals.

This will also give us better feedback in GitHub's UI than right now, where we remove the approvals label, but still see the approvals in the reviewers list. The branch protection rule should dismiss them entirely.

Also to consider: How is `12.approved-by: package-maintainer` to be defined? We defined `11.by: package-maintainer` as "the PR author must be maintainer of all touched packages". I don't think this definition makes sense for the approval label (and doesn't seem to be used like this in practice right now). So I went with "at least one reviewer needs to maintain at least one of the touched packages" to add this label.

Resolves #307917.

## Things done

It's hard to test it in my own fork, because I can't approve my own PRs. I did some basic testing with approvals created by CI, though - this should work. I did not test the different scenarios of "approving while eval is still running", "approval after eval ran", "dismissal" etc. - but they all just trigger the same workflow without any special conditions. So I'm fairly confident it should work.

- [x] Basic testing in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415259
base-commit: 4fec52fbde98b3fad2834c6b8574cb955a664fc8
