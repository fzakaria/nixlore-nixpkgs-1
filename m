From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:24:25 +0000
Message-ID: <419878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By re-organizing the flow in `handle()` we can start labeling both issues and pull requests, and only make the relevant API requests for the PR-case.

At first glance, we might think that we only need to label the big batch list of issues and not those recently updated: But that's wrong, for recently updated issues it's important to label quickly, because the stale label needs to be *removed*, too.

~~Also fixes two more minor bugs in the labels workflow that I found while testing.~~ (merged in #420455 already)

TODO:
- [x] Add `issues: write` privilege to nixpkgs-ci app before merge. https://github.com/NixOS/org/issues/133

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419878
base-commit: d686404a19a46d364bd962b2d30103431afc070f
