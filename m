From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Mon, 26 May 2025 16:29:27 +0000
Message-ID: <411160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By splitting the actual "request reviews" part into a separate job and then a re-usable workflow, we can avoid running the full Eval workflow after undrafting a PR. So instead of waiting for 5-6 minutes (and burning some CI resources) after undrafting a PR, you'll now wait ~1 minute, assuming Eval was already finished earlier, before maintainers are pinged. Cool.

This will also make it easier to approach https://github.com/NixOS/nixpkgs/pull/373527#issuecomment-2906912458.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411160
base-commit: ade1ccc22a80c3ee3723194b4db9e893cd6f5359
