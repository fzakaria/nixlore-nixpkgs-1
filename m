From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/*: tag manpage references
Date: Mon, 27 Jan 2025 01:18:31 +0000
Message-ID: <377184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377184
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically the second commit in https://github.com/NixOS/nixpkgs/pull/377170 on steroids, candidate for https://github.com/NixOS/nixpkgs/issues/346453

Candidates were made using
```shell
#!/usr/bin/env nix-shell
#!nix-shell --pure -i bash -p ripgrep sd jq git

git restore .

# convert foobar(1) manpage references to {manpage}`foobar(1)`
while read fname; do
    echo $fname

    # list all found manpage references
    # rg '[a-zA-Z.-]+\([0-9]+\)' "$fname" --json | jq '.data.submatches[]?.match.text' -r | sort -u

    (set -x
        sd ' `([a-zA-Z.-]+\([0-9]+\))`' ' {manpage}`$1`' "$fname"
        sd '\(`([a-zA-Z.-]+\([0-9]+\))`\)' '({manpage}`$1`)' "$fname"
        sd '\b([a-zA-Z.-]+\([0-9]+\))' '{manpage}`$1`' "$fname"
        # undo double manpage tagging
        sd '\{manpage\}`\{manpage\}`([a-zA-Z.-]+\([0-9]+\))``' '{manpage}`$1`' "$fname"
    )

done < <(rg '[a-zA-Z.-]+\([0-9]+\)' -tnix nixos/ -l)

git restore nixos/tests
```
and picked with `GIT_DIFF_OPTS='--unified=20' git add -p` for improved context.

The second commit was made using
```
jq <doc/manpage-urls.json 'to_entries[] | "rg -F \"[\(.key)](\(.value))\" nixos/ -l | xe sd -F \"[\(.key)](\(.value))\" \"{manpage}`\(.key)`\""' -r  | tr \" \' | bash -x
```
The third commit and onward are manual cleanups and fixes

---

The next stage is to either (a) expand `doc/manpage-urls.json` with more urls or (b) add `https://linux.die.net/man/` as a fallback, or (c) both. (see https://github.com/NixOS/nixpkgs/pull/208762.)

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/377184
base-commit: 88a55dffa4d44d294c74c298daf75824dc0aafb5
