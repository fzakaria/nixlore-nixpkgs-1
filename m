From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mpvScripts.buildLua: Add `extraScripts` parameter, infer `scriptName` better
Date: Sat, 11 Nov 2023 23:06:48 +0000
Message-ID: <266926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266926
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In `mpvScripts`:
- `buildLua`
  - Add `extraScripts` parameter, don't expand globs in `scriptPath`.
   this makes extending `buildLua` to handle scripts packaged as directories a lot simpler.
  - Infer `scriptName` from `scriptPath` before falling back to `${pname}.lua`
- Update `quality-menu` and `thumbnail` in consequence
  as a bonus, this made `quality-menu` a fair bit cleaner  <3

## Context

Mpv has well-defined expectations for where to find scripts: either `scripts/${name}.ext` or `scripts/${name}/main.ext`.

In an ideal world, this is what upstreams would use, and the packaging helper wouldn't need globs or `extraScripts`.
Unfortunately, a number of upstreams ship either a bunch of dependencies directly in `scripts/`, or in `script/${name}_external`.

I was previously using shell patterns in `scriptPath` to cope with those cases, but it got in the way of implementing directory-based scripts as needed for #266501 and #266505.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266926
base-commit: 67ee67d1d8d25f676ba2daa1b57bcd2fe275f6ed
