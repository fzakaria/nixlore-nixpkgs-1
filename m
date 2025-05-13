From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] workflows: improve testability
Date: Tue, 13 May 2025 20:23:05 +0000
Message-ID: <406852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, testing your changes for workflows is a bit annoying, because it always has to happen in your fork. Additionally, some jobs are just disabled for forks, which is another hurdle.

This PR tries two things:
- Adds another `pull_request` event to most workflows, where sensible. This only triggers when the workflow itself is changed. Since the workflow runs in the context of the head commit, it has two main differences: (1) It runs the workflow files from the PR, aka the latest changes and (2) it doesn't have access to the secrets. Thus, I added conditionals where needed to skip some steps if no secret is available. The latter improves testability in PRs, but also in forks, where those secrets might not be set as well.
- Removes some of the "repo owner == NixOS" conditions, which prevent jobs from running in forks. All potentially failing jobs / steps should be conditioned on the availability of secrets anyway. Unfortunately labels and code-owners won't work that way, so still can't be tested easily.

## Things done

Not tested, yet - still need to confirm this actually works.

- [x] Tested in my fork
- [x] Tested in this PR (hopefully it works)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406852
base-commit: 3c5ac8ecfa2c25e33cbf31c6ddd0f5a9f2acec13
