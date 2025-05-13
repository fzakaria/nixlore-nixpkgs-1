From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] python3Packages: unbreak packages that no longer seem to be broken
Date: Tue, 13 May 2025 07:28:31 +0000
Message-ID: <406692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406692
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to #317828.

I ran the following very hacky command to generate a list of all python312Packages that were marked as `broken`, but where builds on the broken platform "succeeds" (in that it exits with status 0), for `aarch64-darwin`, `x86_64-darwin`, and `aarch64-linux`:
```bash
nix eval --system [platform] --json -f . python3Packages --apply \
  'builtins.mapAttrs (name: value: if (builtins.tryEval value).success && value != null then value.meta.broken or null else null)' | \
    jq -r 'to_entries | map(select(.value == true) | .key) | .[]' | \
    sed -E 's/(.*)/python312Packages.\1/' | \
    env NIXPKGS_ALLOW_BROKEN=1 NIXPKGS_ALLOW_UNFREE=1 parallel -j8 \
      'nix build --system [platform] -f . {} 2>/dev/null && echo "{}" || true'
```
I then provide that list to Claude Code using the following prompt:

---

Prompt
The following packages in `nixpkgs` are marked as `broken` on one of `aarch64-darwin`, `x86_64-darwin`, or `aarch64-linux` but build successfully on one or more of the platforms they were marked as `broken` on with `NIXPKGS_ALLOW_BROKEN=1`:
```
[packages]
```
Packages are sometimes marked as `broken` due to upstream issues that prevent the package from building on a given platform. However, sometimes later a fix is implemented upstream, but the `broken` status is not removed in `nixpkgs`.

For each of these packages please look at:
* the package definition in `nixpkgs`;
* the commit where they were marked as `broken`; and
* the pull request that added that commit;

to see if you can find any explanation for why it was marked as `broken`.

(Only escalate the the next one in the list if the previous one didn’t provide you with the information you were looking for.)

If any of these give an indication that this was due to a transient upstream issue (or something similar, or was done as part of a bulk/treewide change). Test building the package on all platforms for which it is currently marked as broken (out of `aarch64-darwin`, `x86_64-darwin`, and `aarch64-linux` as relevant). Use the following command for builds:
```
env NIXPKGS_ALLOW_BROKEN=1 NIXPKGS_ALLOW_UNFREE=1 nix build -f . [package] --system [platform]
```
(Builds can sometimes take a long time, so ensure the build can run for at least 10 minutes by default.)

If it builds successfully (and the build logs don’t highlight any issues of concern that could indicate why the package is marked as `broken`)  remove the `broken` status (along with any imports that might no longer be in use like `stdenv`, though build again afterwards to confirm removing anything like that didn’t cause any unforeseen issues) and then create a commit with a message of the following form:
```
[package]: unbreak on [list of platforms]
```
(You should assume that if it builds fine on `aarch64-linux` it will also build fine on `x86_64-linux`. If both Darwin platforms should be on the list just include “Darwin” in the list. Same for “Linux”. If the package was marked as `broken` on all platforms, just used the commit message “[package]: unbreak”.)

Examples:
```
python312Packages.pytest-annotate: unbreak on Darwin
python312Packages.pynetdicom: unbreak on `aarch64-darwin`
python312Packages.nnpdf: unbreak on `aarch64-{darwin,linux}`
python312Packages.sphinx-markdown-parser: unbreak on Darwin and `aarch64-linux`
```
Sometimes a package is marked as `broken`, even if it builds successfully due to runtime issues with the package on a given platform, etc. As such, just because a package builds on a platform, does not mean it shouldn’t be marked as `broken`. If you don’t have a clear indication from doing the above, that the package should not be marked as `broken`, use web search to try and figure out why the package might be broken on certain platforms.

If the package should remain `broken` and there is a comment in the package definition in `nixpkgs` above the line where it was marked as broken, do nothing and move on to the next package. If there is no comment, add one (line length should never exceed 100 characters) and make a commit with a message of the form:
```
[package]: add explanation for `broken` status
```
Sometimes packages are marked as `broken` when really they aren’t supported on a given platform. If that’s the case based on your findings, make the appropriate changes (e.g., remove the relevant platform(s) from `meta.broken` and exclude from `meta.platforms`), and make a commit with a message of the form:
```
[package]: mark as unsupported on [list of platforms]
```
Make a todo list to track progress.

---

While it wasn't completely hands off, with light supervision and a little bit of prodding and course correcting here or there, it mostly did all the work on its own (while I mostly did other things) and definitely caught a few things I wouldn't have.

The following packages were marked as `broken` and did build on one of the platforms that they were marked as such on, but were left that way due to being truly broken with appropriate documentation:
```
python312Packages.linien-common
python312Packages.linien-client
python312Packages.telethon-session-sqlalchemy
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406692
base-commit: c6c1ed657c287b2f2bcfeeeafdaf843520e8514a
