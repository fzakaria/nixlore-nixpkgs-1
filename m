From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows: force CLI color when running nixpkgs-check-by-name
Date: Mon, 22 Apr 2024 01:28:15 +0000
Message-ID: <305873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305873
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Currently something about the environment in which GH action is running, the [colored](https://crates.io/crates/colored) library does not think ANSI colors are supported, but GH actions support them.

I have done some testing in this repo:

https://github.com/willbush/throwaway-miette-gh-action-test/actions/runs/8777029939/job/24081383467

And I'm fairly certain env var `CLICOLOR_FORCE: 1` should fix colors.

[Here](https://github.com/NixOS/nixpkgs/actions/runs/8776849759/job/24080950111#step:7:15) is an example of it currently *not* working when [it should be](https://github.com/willbush/nixpkgs-check-by-name/blob/b82b53e6c596c040076300f81e7bfbff7c4b9ba1/src/main.rs#L130).

## Things done

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305873
base-commit: 9dc4bec1a2ece069bd3bed8590f7a9ed994acf75
