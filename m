From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mupdf: `mutool -v` can't load dylibs on aarch64-darwin
Date: Thu, 07 Dec 2023 23:30:22 +0000
Message-ID: <272789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272789
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On my M1 macbook pro, a executing `mutool -v` will complain with the following:
```shell
dyld[85912]: Library not loaded: build/shared-release/libmupdf.dylib
  Referenced from: <no uuid> /nix/store/53anxhdg9mqh8cj568hrqd8w8yfxp07f-mupdf-1.23.5-bin/bin/mutool
  Reason: tried: 'build/shared-release/libmupdf.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSbuild/shared-release/libmupdf.dylib' (no such file), 'build/shared-release/libmupdf.dylib' (no such file), '/usr/local/lib/libmupdf.dylib' (no such file), '/usr/lib/libmupdf.dylib' (no such file, not in dyld cache)
fish: Job 1, 'result-bin/bin/mutool -v' terminated by signal SIGABRT (Abort)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build github:nixos/nixpkgs/master#mupdf`
2. `./result-bin/bin/mutool -v`

### Expected behavior
Version information is outputted, as dyn libs are found.

### Additional context
Affects the `img2pdf` package, which other packages depend on, like `paperless-ngx`.

Discovered when creating #272563

### Notify maintainers
@vrthra
@fpletz
@lilyinstarlight

### Metadata
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - nixpkgs: `not found`

[user@system:~]$ nix flake metadata nixpkgs
Resolved URL:  github:NixOS/nixpkgs/nixpkgs-unstable
Locked URL:    github:NixOS/nixpkgs/09ec6a0881e1a36c29d67497693a67a16f4da573
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/wk5dq7iwpd8yb4mnhb98k687kgdqachh-source
Revision:      09ec6a0881e1a36c29d67497693a67a16f4da573
Last modified: 2023-12-04 06:43:35
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272789
