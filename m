From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sat, 14 Jun 2025 21:41:52 +0000
Message-ID: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came out of the after-merge discussion in #415259.

Instead of relying on `workflow_run` events, we now trigger the labeling workflow by schedule. This avoids all permission/secrets problems of running in the `pull_request_review` context - and also gets rid of the "waiting for approval to run workflows" button for new contributors that sometimes comes up right now.

Also, it's more efficient. Previously, the labeling workflow would run on *any* `pull_request_review` event, which happens for all comments, too. So quite a few runs.

This will cause a delay of up to 1 hour with the current settings until approval labels are set. Depending on how long the job normally runs we can adjust the frequency. The workflow is written in a way that will work no matter what the frequency ends up being, even when it's interrupted by transient GHA failures: It will always look at all PRs which were updated since the last time the workflow ran successfully.

We also add the ability to run it manually via UI. This is useful:
- When fixing bugs in the labels workflow to run it all the way back to where the bug was introduced.
- When introducing new labels, to get a head start for a reasonable number of PRs immediately.

Of course, the workflow is also still run directly after Eval itself. This is also the only case that the actions/labeler steps will run, since they depend on the `pull_request` context.

As a side-effect this also handles #416719 better. I wouldn't close it with that, because old PRs are not labeled correctly, yet. But at least the job should not fail anymore.

## Things done

Of course, the interesting question will be how this behaves at the scale of Nixpkgs, compared to my lonely fork.

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416808
base-commit: 6085eb03d44c641ea8b3c2100f52332e5bdc3f1b
