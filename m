From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/no-channel: run again when base changed
Date: Mon, 05 May 2025 19:50:52 +0000
Message-ID: <404461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the branches filter, the job would **not** re-run when only the base-branch was changed, thus leaving the contributor with a failed check.

With this change, the job should be triggered again and then skipped in this case, so the check in the list should be replaced with a skip.

Note, this also means that this step will show up in every PR as skipped, even when it was never failed before.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404461
base-commit: 76084a6a33d44d5de3ca0147fd618a9e122d70d6
