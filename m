From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Mon, 04 Dec 2023 17:07:02 +0000
Message-ID: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- `mpvScripts.buildLua`: Fix bug in `scriptName` inferrence
  `wrapMpv` expects `scriptName` to be the name of the file/directory under `share/mpv/scripts`
- Add 2 generic tests to all drvs in `mpvScripts`:
  - `scriptName-is-valid` checks that a given drv provides `share/mpv/scripts/${drv.scriptName}` as `wrapMpv` expects;
    this would have caught the bug in `buildLua`
  - `single-main-in-script-dir`: if the script is a directory (under `share/mpv/scripts`), check there is exactly one `main.*` file


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Ran all package tests under `mpvScripts`
  except for derivations under non-free licenses
- [x] Tested compilation of all affected packages with `nixpkgs-review`
  No rebuild needed
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  No change in the drv's outputs
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272088
base-commit: e18dd77cff5144f6ab778264c3dcbd946ff3142f
