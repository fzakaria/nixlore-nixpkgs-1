From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] apitrace: add enableGui option
Date: Thu, 19 Dec 2024 21:49:25 +0000
Message-ID: <366643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366643
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation for this change is to be able to cross-compile apitrace, at least without the GUI. Fixing GUI cross-compilation is blocked by #269756.

Note that we also move `python3` into `nativeBuildInputs`, which is also required to make cross-compilation work.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] x86_64-linux -> aarch64-linux cross (with `enableGui = false`)
  - [x] aarch64-linux -> i686-linux cross (with `enableGui = false`)
  - [x] aarch64-linux
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - [x] Tested `qapitrace` and `apitrace replay` on x86_64-linux and aarch64-linux
  - [x] Tested `glxtrace.so` on i686-linux (under fex-emu)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366643
base-commit: d38f85be7864a60182416668a64f3b1c9238a1d2
