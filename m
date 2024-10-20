From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Sun, 20 Oct 2024 21:17:40 +0000
Message-ID: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed version of #309025, which was rolled back due to a bug (not caught by ofborg somehow?)

See that PR for prior discussion.


## Description of changes

- [x] Default `services.openssh.authorizedKeysInHomedir` to `false` **on `stateVersion` 24.11 and later**
  By request of maintainer, and would prevent future issues similar to #31611
- [x] Warn when only pubkey authentication is configured, keys are only taken from declarative configuration, and no user has an SSH key configured.


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- Tested, as applicable:
  - [x] `nixosTests.openssh`
  - [x] Manually tested the warning
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [x] (Module updates) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350097
base-commit: 8bddb61b6582caef70a8bf6c252e6fa5364861f1
