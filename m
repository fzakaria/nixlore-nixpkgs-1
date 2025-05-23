From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/backport: avoid retriggering workflows after adding "has: port to stable" label
Date: Fri, 23 May 2025 10:06:11 +0000
Message-ID: <410099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410099
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After creating the backport successfully, we previously created the "has: port to stable" label with the Nixpkgs CI App's token. This would trigger another labeled event for the backport workflow. This only appears as "skipped", so doesn't use any resources, but it clutters the GitHub Actions output with useless skipped workflows.

Using `github.token` does not trigger any other workflows so avoids that problem.

## Things done

Not explicitly tested, but:
- The permissions are taken 1:1 from the `labels` workflow, which also needs to add labels.
- The `gh` [docs](https://cli.github.com/manual/gh_auth_login) mention using `GH_TOKEN: ${{ github.token }}` in CI.
- We know that `github.token` doesn't trigger CI, that's why we're doing the whole dance with GitHub Apps in the first place.

So this should work.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/410099
base-commit: e396b3f7d4807d5cbc66d79fb224e1d2e0beb418
