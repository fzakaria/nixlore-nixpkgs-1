From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] formats: Set `preferLocalBuild` and `allowSubstitutes`
Date: Sat, 25 May 2024 17:42:15 +0000
Message-ID: <314653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314653
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- `formats`: Ensure all builders set `preferLocalBuild`
  Otherwise, the overhead of distributed builds is spent on many trivial format conversions.
- `formats.javaProperties`: Don't set `!allowSubstitutes`
  The `generate` builder was using [`runCommandLocal`], which prevents fetching an already-built version from a remote substituter/cache.

[`runCommandLocal`]: https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-runCommandLocal


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - `pkgs-lib.tests.{formats, java-properties}`
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314653
base-commit: 3e280884c0b0e8222ec6b05a99db01505964e1c3
