From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ci/github-script: move from ci/labels; allow single PR testing and non-dry mode
Date: Sun, 13 Jul 2025 17:52:38 +0000
Message-ID: <424872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves the local environment for the `labels.js` script. Starting with a few refactors moving thing into `ci/github-script`. This will allow us to add more of these scripts we use in workflows in this local test environment. The whole rate-limiting / bottleneck functionality is extracted in a re-usable file, because surely we'd want any such new script to use the API sensibly as well.

While at it, also add the ability to run this for a single PR at a time. This is needed for most other scripts we can imagine adding here, because I don't see us adding multiple different scheduled jobs like the labeler. But targeting a single PR is also useful for the labeler itself - to test specific cases against the nixpkgs repo, which would otherwise burn through quite a few API calls on every test, slowing down the feedback cycle during development.

Also adds the `--no-dry` mode as wished in https://github.com/NixOS/nixpkgs/pull/423304#discussion_r2192354105 to test that these things *actually* work.

## Things done

- [x] Tested locally!
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424872
base-commit: fa4966631ba828f5cca307c31ae0b545dc3c013a
