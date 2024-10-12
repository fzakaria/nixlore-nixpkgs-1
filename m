From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/request-reviews: Avoid duplicates with different casings
Date: Sat, 12 Oct 2024 03:31:58 +0000
Message-ID: <348030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348030
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to have different casings in OWNERS, so we need to handle that

Seen in https://github.com/NixOS/nixpkgs/actions/runs/11302175036/job/31437638469?pr=347626 where it tried requesting a review from `Infinisil` because it's declared with that casing: https://github.com/NixOS/nixpkgs/blob/d4c28e77c38d73b23346656c102a94d90af3cf60/ci/OWNERS#L257, and the PR author check didn't filter this out because my username is `infinisil`.

### Things done
- [x] Ran it locally and verified that I don't appear in the list anymore:
  ```
  $ nb -A requestReviews
  $ DRY_MODE=1 result/bin/request-reviews.sh NixOS/nixpkgs 347626 ci/OWNERS
  ```

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/348030
base-commit: d4c28e77c38d73b23346656c102a94d90af3cf60
