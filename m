From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: Don't set `!allowSubstitutes`
Date: Sat, 25 May 2024 19:36:53 +0000
Message-ID: <314664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314664
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Went through `nixos/modules` and replaced (most) uses of `runCommandLocal`:
it [sets `allowSubstitutes` to `false`][runCL], forcing users to rebuild the drvs locally, even in cases where the configuration is left to defaults etc.

[runCL]: https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-runCommandLocal


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - [x] akkoma
    - [x] apcupsd
    - [x] fish
    - [x] home-assistant
    - [x] nextcloud
    - [x] prometheus
    - [x] unbound
    - [x] xmonad
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314664
base-commit: ff688dd2b2d4e43818bf866dea3262719f7e3706
