From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidndk-pkgs: do not force armv4t for armv7a
Date: Fri, 28 Feb 2025 03:52:37 +0000
Message-ID: <385722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385722
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `arm-linux-androideabi` as `-target` will cause clang to assume `armv4t` instead of `armv7a` and subsequently inject all kinds of builtins into the produced code. However the necessary polyfills for the builtins do not exist in any of the shipped libraries. E.g. `__sync_val_compare_and_swap_1`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385722
base-commit: f61bd35c9f3711d85a39a1acffb3f85d2f521e1d
