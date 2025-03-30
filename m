From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/bash: reset title bar when logging out from remote NixOS system
Date: Sun, 30 Mar 2025 01:34:37 +0000
Message-ID: <394498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394498
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation for this change is to fix the issue where if you `ssh` into a NixOS system and then log out the title bar is permanently hosed.  Specifically, when you `ssh` into a NixOS system it will add `${USER}@${HOST}` to the title bar, but when you log out of that system the title bar will still have `${USER}@${HOST}` afterwards.

The solution I went with is the one described in [this StackOverflow answer](https://superuser.com/a/339946) to reset the title bar using the `/etc/bash_logout` script, which will then prompt the local shell to restore its own default title bar.  That in turn entailed adding a new NixOS option to configure `/etc/bash_logout`.

Note that `/etc/bash_logout` is a NixOS-specific thing.  Stock Bash doesn't support a global `/etc/bash_logout` script and only supports user-local `~/.bash_logout` scripts but Nixpkgs patches Bash to support `/etc/bash_logout`, which is why this change works.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/394498
base-commit: 9eb0e7f29dcae57c21536867c1a3a50e744a1fce
