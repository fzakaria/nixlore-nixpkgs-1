From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] workflows: cleanup & refactor checkouts
Date: Sun, 25 May 2025 12:56:57 +0000
Message-ID: <410791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core idea here is to make it harder to accidentally do bad things when checking out nixpkgs in CI. The most obvious thing is to avoid running code from the untrusted PR branch, of course. Just using the terms "merge commit" and "target commit" is not really telling that story, though. So, I renamed the checkout locations to `untrusted/` and `trusted/` instead. This means you'll have to explicitly write either "trusted" or "untrusted" when referring to any of them, which makes it mostly obvious when executing untrusted code. To encourage this pattern, I'm also moving the the checkouts into `actions/get-merge-commit`. You'll have to explicitly do something very different to break it now.

Found some inconsistencies, too:
- A bug for PRs with merge conflicts and multiple commits. In this case, the parent of the merged commit is **not** equal to the target commit, because those are head and base commits of the PRs branch respectively.
- Slight refactor of `actions/get-merge-commit` to use `core.setOutput`.
- The `nixpkgs-vet` workflow... actually executes untrusted code, because it creates a download URL from the pinned version which is taken from the head branch... It doesn't have access to any secrets, so I don't think this is critical. By moving to the pinned nixpkgs instance, ~~provided by the trusted target commit~~which is run in the nix sandbox, this is avoided. Also a regular `nix-build ci` will now include nixpkgs-vet, too, albeit only running the basic checks, not the "ratchet" checks.
- I would have liked to slightly optimize our checkouts with `git worktree`, but hit a [Nix bug](https://github.com/NixOS/nix/issues/6073). Slightly annoying to debug, because the `lix` I am using locally works just fine with worktrees, so that was confusing.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/410791
base-commit: ad713b13c210d7d72d24f71f968bddde5868a47f
