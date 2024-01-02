From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] canonicalize-jar: fix and refactor
Date: Tue, 02 Jan 2024 18:29:12 +0000
Message-ID: <278322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278322
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/278518
Alternative to: https://github.com/NixOS/nixpkgs/pull/286805

This PR introduces some changes to `canonicalize-jar` and `canonicalize-jars-hook`, which are quite underutilized currently in Nixpkgs.

They unpack `.jar` files, patch the creation dates (usually the MANIFEST.MF file needs this), then modify the `MANIFEST.MF` file and repack the jars.

## Motivation

I wanted to fix (make deterministic) some java-based derivations (mostly built with `ant`) but it turns out, there are some issues with `canonicalize-jar` currently.

I encountered one of the issues when trying to package `openrocket`, but after some searching I found that `projectlibre` also has this issue:
Sometimes, when you try to `unzip` a `.jar` file, it will complain about overriding existing files. This is because somehow in the build steps, some files were included in a `.jar` file multiple times.

The hook currently uses `unzip` for unpacking jars.
`unzip` will show a prompt for file replacement when encountering these overlapped files.
This can be circumvented by doing `unzip -o ...`
Sadly, this only works when there are not too many files (it worked with `projectlibre` jars)

However, when there are too many overlapped files (like with [`openrocket`](https://openrocket.info/downloads.html?vers=23.09#content-JAR), it will show the following error:
```
error: invalid zip file with overlapped components (possible zip bomb)
```
possible solutions:
### using `unzip`
There is a way to get `unzip` to not think the file is a zipbomb: first using `zip` with the `-F` or `-FF` flag to create a fixed version of the jar, which can afterwards be extracted with `unzip`. I went with this one for now.

Some other candidates that were not perfect:

### using `jdk`'s own `jar` execuable
This is the most obvious solution, as this is the official way of unpacking jars.
However there may be some concerns about this increasing closure size when the original derivation isn't using the same `jdk` version. This could be solved if we just expect the consumer of the hook to provide the proper jdk in `nativeBuildInputs`

### using `fastjar`
This seemed really promising at first, as `fastjar` is a standalone reimplementation of the `jar` command in `C`. A downside of using it would be that it is really outdated software.

### using `7zz`
`7zz` apparently doesn't have this "zipbomb" protection. However it struggled to unzip some special cases.

## Changes:

I did a general refactoring of the script(s)

Now unpacking `.jar` files will not throw an error in the above mentioned cases.

The implementation for the canonicalization of the manifest files was flawed as it was currently, as it didn't respect linebreaks in properties when sorting the lines.

If a line in a manifest file is set to have more than 72 bytes of characters, java forces the line to break to the next line with a space as an indentation.
Source: https://docs.oracle.com/javase/8/docs/technotes/guides/jar/jar.html

The sorting could be done properly with a custom script.
The original author of the line said in a PR that the manifest attributes can be random in order, that's why it needed to be sorted. After some experimenting it seems to me that the attributes have a stable order. Because of this, I have removed that part.

The hook will no long try to fix `MANIFEST.MF`, so this PR actually closes: https://github.com/NixOS/nixpkgs/issues/16409

## Remaining problems:
a zip/jar file doesn't always use the same compression type for all its entries. Because of the fact that we unzip the file, we lose this original type-info, so we cannot rezip it perfectly. This caused an issue in the case of Stirling-PDF (and would also for any other package using Spring Boot). Luckily, gradle has some built in ways of handling timestamps, so this hook wasn't needed.

## Conclusion
I don't believe this is the perfect way to fix jar files, as most build systems have their own way of patching timestamps. However, I think that in cases where there isn't a built-in way of setting a build-timestamp (e.g. `prismlauncher`), this can still be useful.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/278322
base-commit: 35ff7e87ee05199a8003f438ec11a174bcbd98ea
