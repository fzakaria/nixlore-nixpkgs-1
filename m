From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mpvScripts.twitch-chat: refactor
Date: Sun, 09 Mar 2025 15:51:33 +0000
Message-ID: <388458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388458
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `mpvScripts.twitch-chat`:
- replace `PATH`-wrangling with `buildLua`'s `runtime-dependencies`
  (the `buildLua` feature is implemented in cb5b5f1553c2395f400d445e2a6c507da5c3a2fe, taken from #388475)
- turn explicitely-recursive attrset into a regular one (no self-reference was used)
- replace custom `installPhase` with `scriptPath`
  in the process, treat this as a directory-packaged script, as upstream released (may make future updates easier)
- exclude `screenshot.webp` from source archive (and subsequently from the packaged script)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
  @trueNAHO, could you help test this?
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388458
base-commit: af0cce4ac3b892ea74ac36f0f5c83f7533a6b1a8
