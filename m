From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows: replace API calls from bash with github-script
Date: Sat, 31 May 2025 12:40:06 +0000
Message-ID: <412659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412659
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a while, all new API calls in workflows were written with `actions/github-script`. This PR is a refactor to rewrite the remaining bash scripts with it as well. For a little bit of background, see https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116427069. TLDR: github-script supports context natively, thus discouraging possibly insecure string interpolation.

The eval workflow's "wait for target run" script is using a slightly different approach. Instead of waiting for the completion status of that run, it just checks for the availability of artifacts for download. This is the same approach that the newly introduced `reviewers.yml` workflow uses and results in a bit simpler code, because fewer different API requests need to be made.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412659
base-commit: 9137f06a0b34d4e8ab3a8fed5fa98ab285db73ac
