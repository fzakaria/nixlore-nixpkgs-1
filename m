From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Tue, 25 Jun 2024 23:25:14 +0000
Message-ID: <322512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a decently-sized step towards having a fully nixfmt-formatted Nixpkgs (https://github.com/NixOS/nixpkgs/issues/322520) :tada:. I'd like others in the @NixOS/nix-formatting to approve this.

This PR makes it such that the existing workflow to check Nix formatting gives clear instructions on how to fix unformatted files.

It does so by introducing a `shell.nix` file for Nixpkgs that provides users with a pinned `nixfmt` version that matches CI.

Along with it comes a workflow to check that `nix-build shell.nix` works on `x86_64-linux` and `aarch64-darwin` (the two relevant platforms available in GitHub Actions), such that it doesn't break randomly

This PR introduces _2_ new entries in the root of the directory tree (`shell.nix` and `ci` for some extra CI bits), exciting!

## Things done
- [x] Successfully ran `nix-shell` and `nixfmt pkgs/development/cuda-modules` in it, a directory that's already enforced to be formatted
- [x] Wrote some docs
- [x] Tested formatting CI failure: https://github.com/tweag/nixpkgs/actions/runs/9671086737/job/26681017292?pr=95
  - And successful: https://github.com/tweag/nixpkgs/actions/runs/9671095373/job/26681045327?pr=95
- [x] Tested nix-shell CI: https://github.com/tweag/nixpkgs/actions/runs/9671095369?pr=95
- [x] Added myself to codeowners of new files, and the security team for critical ones
- [x] Set myself as code owner of the formatter workflow file (can't do the formatting team because it doesn't have write access)

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322512
base-commit: 528d851b471aaa6735f39a8f182d74b61848465f
