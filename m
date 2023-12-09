From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] mpvScripts: Add `updateScript` to (almost) every drv
Date: Sat, 09 Dec 2023 20:54:01 +0000
Message-ID: <273195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273195
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Expose `meta.position` in `mpvScripts.buildLua`
  This is undocumented, but seems required for `common-update-scripts` to work.
- Fixed `mpvScripts.mpv-webm.updateScript`
  `nix-update` seems not to work even with the `buildLua` fix.
- Add `updateScript` to `chapterskip`, `convert`, `cutter`, `inhibit-gnome`, `mpris`, `mpv-playlistmanager`, `mpvacious`, `quality-menu`, `simple-mpv-ui`, `thumbfast`, `thumbnail`, `uosc`, `visualizer`, `vr-reversal`, and `webtorrent-mpv-hook`.
  The following packages do not have `updateScript`:
  - `acompressor`, `auto{crop, deint, load}`: part of `mpv`, inherit its `src` and `version`;
  - `blacklistExtensions`, `seekTo`: Already happening in #272108


## Things done

- [x] Ran the update scripts of all derivations under `mpvScripts`:
    nix-shell maintainers/scripts/update.nix --argstr path mpvScripts
- [x] Tested compilation of all affected packages using `nixpkgs-review`
  ~~⚠ Currently failing in `check-meta.nix`~~
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  No change in outputs
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273195
base-commit: 0b157469b7afebfe31e008e532c48540c78082a9
