From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ams-lv2
Date: Wed, 02 Oct 2024 19:55:20 +0000
Message-ID: <346005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346005
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant info can be found at Hydra: https://hydra.nixos.org/build/271985329

The primary cause of breakage is due to updating `pkgs.waf`, which `pkgs.lvtk`, a dependency of this package, used internally as a build tool. I believe [this commit](https://gitlab.com/ita1024/waf/-/commit/bd5c22d484734f7c1b77e16c91a10c7a44fa6c8a) upstream is what caused the breakage, because waf 2.0.27 worked flawlessly.

The fix seems to likely be updating `lvtk`, as its insanely out of date anyways. Problem is that during this time they have introduced a whole new build system (meson), and its not possible to tell how far they've deviated from the old codebase we have rn.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346005
