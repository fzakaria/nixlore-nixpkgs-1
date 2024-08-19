From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [vcpkg] List of ports that don't build in a pure nix environment
Date: Mon, 19 Aug 2024 17:45:29 +0000
Message-ID: <335870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335870
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some vcpkg ports simply doesn't build correctly. We cannot just patch the ports since that would create many more issues because vcpkg expects specific revisions to be from specific commits, and break when using builtin baseline.

We could provide nix specific overlay-ports, but I would argue that reporting upstream issues is the way to go since maintaining overlays would significantly increase maintainer efforts.

Maybe we should also document what build inputs are needed to build certain packages to help users use vpckg on nixos.

Known failures:
 -  [`gettext-libintl`](https://vcpkg.io/en/package/gettext-libintl)
    - Upstream issue: https://github.com/microsoft/vcpkg/issues/39641
    - Upstream PR: https://github.com/microsoft/vcpkg/pull/39662
    - Cause: portfile looking for a global header in `/usr/include`
 - [`icu`](https://vcpkg.io/en/package/icu)
    - Upstream issue: unknown if needed
    - Upstream PR: none
    - Cause:
      ```
      ./../src/c-74_2-src-35bac2c62e.clean/source/configure: line 4620: syntax error near unexpected token `0.20'
      ./../src/c-74_2-src-35bac2c62e.clean/source/configure: line 4620: `PKG_PROG_PKG_CONFIG(0.20)'
      ```
      Could be that the shell I'm running is missing a package
 - [`libpq`](https://vcpkg.io/en/package/libpq):
    - Upstream issue: unknown if needed
    - Upstream PR: none
    - Cause:
      ```
      configure: WARNING: unrecognized options: --without-nls, --without-xml, --without-xslt, --disable-silent-rules, --disable-shared, --enable-static
      configure: WARNING: using cross tools not prefixed with host triplet
      configure: WARNING:
      *** Without Bison you will not be able to build PostgreSQL from Git nor
      *** change any of the parser definition files.  You can obtain Bison from
      *** a GNU mirror site.  (If you are using the official distribution of
      *** PostgreSQL then you do not need to worry about this, because the Bison
      *** output is pre-generated.)
      configure: WARNING:
      *** Without Flex you will not be able to build PostgreSQL from Git nor
      *** change any of the scanner definition files.  You can obtain Flex from
      *** a GNU mirror site.  (If you are using the official distribution of
      *** PostgreSQL then you do not need to worry about this because the Flex
      *** output is pre-generated.)
      ././configure: line 11534: { if ($1 == 5 && ($2 >= 14)) exit 1; else exit 0;}: command not found
      configure: error:
      When cross-compiling, either use the option --with-system-tzdata to use
      existing time-zone data, or set the environment variable ZIC to a zic
      program to use during the build.
      ```
      Could be that the shell I'm running is missing a package

I will update this issue description with new packages as we discover them and report upstream issues.

This list is _not_ exhaustive, only the issues I've encountered at the moment.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix shell nixpkgs#vcpkg nixpkgs#autoconf nixpkgs#automake nixpkgs#pkg-config-unwrapped nixpkgs#openssh nixpkgs#git nixpkgs#gnumake nixpkgs#cmake nixpkgs#ninja nixpkgs#gcc13 nixpkgs#perl
2. vcpkg install <one of the libraries listed above>
3. See that the library don't build, and vcpkg exit with an error code.

### Expected behavior
The library should build and install properly without error

### Additional context
This issue is meant to track the list of all the packages that won't build, and track upstream issues/PR

### Notify maintainers
@Guekka @h7x4 @gracicot

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.8.0-31-generic`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.3`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335870
