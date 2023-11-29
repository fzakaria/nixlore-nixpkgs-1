From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/4]_mpvScripts.uosc:_4.7.0_=E2=86=92_5.1.1?=
Date: Wed, 29 Nov 2023 15:45:03 +0000
Message-ID: <270962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270962
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Under `mpvScripts`:
- `buildLua`:
  - fix bug introduced in #266505: the wrong `scriptName` was generated for scripts packaged as directories; (`scripts/${name}/main.lua`)
  - support passing explicitly-recursive attrsets;
- `uosc`:
  - refactor using `buildLua`;
  - update to v5.1.1, patch to pass the `ziggy` binary (built for the relevant platform) via an environment variable.

@apfelkuchen6, does this seem to you like a sensible way to handle the custom Go binary that uosc now uses?


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)  
  Ran mpv with uosc through `wrapMpv`, the script's UI was available and functional.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270962
base-commit: 216b111fb87091632d077898df647d1438fc2edb
