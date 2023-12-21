From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Test `pkgs/by-name` ratchet check and remove unneeded definition in `all-packages.nix`
Date: Thu, 21 Dec 2023 23:30:53 +0000
Message-ID: <275916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275916
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR does two things:
- It tests the new [ratchet check](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test/nixpkgs-check-by-name#ratchet-checks) for `pkgs/by-name`, which disallows _new_ manual definitions of the form `callPackage ../by-name/... { }` (note the empty attribute set)
  - This is done with an initial commit that adds such a definition. CI should fail
- After confirming CI fails, and only for the new attribute, a commit is force pushed to remove the only existing attribute that uses such a definition. CI allows this, but future PR's won't be able to re-add it again.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275916
base-commit: 02b3c06b1ce6b2fb2af10d99e5c2e99a7cc6bf94
