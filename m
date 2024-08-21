From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Wed, 21 Aug 2024 05:25:11 +0000
Message-ID: <336261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

These damn mass pings are annoying, let's fix it!

This PR introduces an alternate mechanism of doing effectively the same as GitHub's native [CODEOWNERS feature](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners), but with some significant advantages:
- No reviews will be requested for PRs that target the wrong base branch.
- There is no need for user/team to have write access to be requested for reviews.
- Invalidity of the code owners file fails CI

This PR still runs the native CODEOWNERS together with the alternative mechanism, so that we can run it for some time to confirm that it works correctly. Once confirmed, we'll be able to easily turn off the native CODEOWNERS and just rely on the alternate mechanism.

Note that this PR depended on https://github.com/NixOS/org/issues/31

## Tested
- [x] Codeowner pings can't be avoided by changing the code owners in the same PR: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/13
- [x] Can't set non-org members as code owners: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/14
- [x] Reviews can be requested from people without write access: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/15
- [x] Files without owners cause no problems: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/16
- [x] Staging merges cause no problems: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/18
- [x] Pings get prevented and a comment is posted when the base branch is wrong: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/21
- [x] Can't add code owners for non-existent files: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/20
- [x] Drafts don't trigger pings: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/22 (and the CI logs show who would be pinged)
- [x] Undrafting triggers pings: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/23

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/336261
base-commit: 51aea27321d331ffd79d1d1e75d0f31e2e29f7e0
