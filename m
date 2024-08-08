From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] testers.runCommand: init
Date: Thu, 08 Aug 2024 14:47:16 +0000
Message-ID: <333236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- [x] `testers`: add `runCommand` wrapper, for tests requiring network access
- [x] `tests.testers`: add `runCommand` attrset
- [x] `doc`: add `runCommand` to the `testers` chapter
- [x] `python3Packages.bork`: add test using `testers.runCommand`
  a “real world” usecase, and linked as an additional test of `runCommand`


## Rationale

It is not uncommon for package tests to need network access, especially when packaging software whose functionality fundamentaly requires it.

There is currently no obvious and ergonomic way to do it, meaning contributors either do not add tests, or duplicate effort when doing so and risk introducing bugs which are not immediately obvious: for instance, naively adding `outputHash` to the test's derivation will prevent a rebuild when inputs change.

The intent is to provide a correct, easy, and well-documented way of doing so.


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Built `tests.testers.runCommand`
- [x] Tested basic functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333236
base-commit: 3e8666bce952916df704e390989641705b193ab1
