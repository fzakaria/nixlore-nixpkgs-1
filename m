From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewideish: make use of lib.cmakeBool and lib.cmakeFeature
Date: Fri, 26 Jul 2024 21:47:15 +0000
Message-ID: <330278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330278
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Replace strings in `cmakeFlags` with [`lib.cmakeBool`](https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L868-L871) and [`lib.cmakeFeature`](https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L886-L889).

This PR is intended to get a conversation going whether there is interest in this type of clean-up work and if yes how to best coordinate it.
Maybe folks have improvement suggestions for the script below to have it function properly in all cases or ideas on how to best break this into more manageable PRs.

For the proposed changes as they are now the `cmake-option.sh` script below was run, note that it intentionally only changes ~50 packages to limit the potential rebuilds. If folks believe this PR is headed into the right direction and provides value the script can be run treewide (possibly in chungs) with the necessary manual adjustments (none were made for this draft PR).

As you've been involved in a previous treewide PR of mine I'm interested in your opinion too, @Aleksanaa, @mweinelt.

`cmake-option.sh`
```sh
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p silver-searcher gnused

cat <<EOF>cmake-option.sed
#!/usr/bin/env sed -En
/cmakeFlags/,/];/s/"-D([^=]*)=(.*)"/(lib.cmake "\1" \2)/
/cmakeFlags/,/];/s/[^a-z](ON|TRUE)\)/ true)/i
/cmakeFlags/,/];/s/[^a-z](OFF|FALSE)\)/ false)/i
/cmakeFlags/,/];/s/(lib.cmake)[[:space:]]("[^"]+") .*if ([^ ]*).*"O(N|FF)".*else.*"O(N|FF)".*/\1Bool \2 \3)/i
/cmakeFlags/,/];/s/(lib.cmake)[[:space:]](.*(true|false))\)/\1Bool \2)/
/cmakeFlags/,/];/s/(lib.cmake)[[:space:]]("[^"]+")[[:space:]](.*)\)/\1Feature \2 "\3")/
# Uncomment the next line for debugging purposes
#/cmakeFlags/,/];/p
EOF

# Remove the | head -XXX
# to run the script treewide.
ag -G '\.nix$' -l 'cmakeFlags *=' \
    | sort \
    | head -50 \
    | xargs sed -i '' -Ef cmake-option.sed
```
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330278
base-commit: 6d85a903daada3abc56e21242742b23fca3a4404
