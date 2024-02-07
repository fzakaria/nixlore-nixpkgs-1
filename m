From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Improve `pkgs/by-name` code, minor fix
Date: Wed, 07 Feb 2024 23:08:41 +0000
Message-ID: <287083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287083
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Mainly code cleanup, but that also discovered a problem, which is fixed with the cleanup.

- https://github.com/NixOS/nixpkgs/pull/275539 had false negative bug that would've made https://github.com/NixOS/nixpkgs/pull/284591 succeed CI, even though `sbcl` isn't using `pkgs.callPackage ...` directly.
- CI however failed due to a different false positive bug, which was fixed with https://github.com/NixOS/nixpkgs/pull/285089, though that wasn't implemented fully, only triggering for new packages, but at that point `sbcl` was already merged as is, since I discounted the CI failure as a false positive
- Only now that I cleaned up the code I'm realising the above. This PR fixes it.

See the commit messages for more details.

I'll merge this myself soon after CI is successful.

This work is sponsored by [Antithesis](https://antithesis.com/) and [Tweag](https://www.tweag.io/) :sparkles:

## Things done

- [x] Ran `nix-build -A tests.nixpkgs-check-by-name.tests` successfully on `x86_64-linux`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287083
base-commit: 7b773b5f42e96a2222695fe301171a1bc3cffb38
