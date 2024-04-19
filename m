From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] symphony: init at 5.7.2 and rPackages.Rsymphony
Date: Fri, 19 Apr 2024 12:19:10 +0000
Message-ID: <305301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305301
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

EDIT: 2024-04-20 thanks to the help of @jbedo and @Kupac , this works now! Tested with example from documentation:
```
library(Rsymphony)

obj <- c(2, 4, 3)
mat <- matrix(c(3, 2, 1, 4, 1, 3, 2, 1, 2), nrow = 3)
dir <- c("<=", "<=", "<=")
rhs <- c(60, 40, 80)
max <- TRUE
Rsymphony_solve_LP(obj, mat, dir, rhs, max = max)

```
This PR contains two commits: one that adds the Symphony solver, and another that fixes the build for the R package.

Original message:
Trying to fix `rPackages.Rsymphony`. I've first added the `symphony` software in `pkgs/by-name/sy/symphony/package.nix` and this builds successfully. I'm able to drop in a shell and execute it with:
```
nix-shell -I nixpkgs=. -p symphony
```
When building it, the following message appears:
```
Libraries have been installed in:
   /nix/store/r11wx6bcf8kxfdkigspbbdzgg4mvq6yf-symphony-5.7.2/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the `-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the `LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the `LD_RUN_PATH' environment variable
     during linking
   - use the `-Wl,--rpath -Wl,LIBDIR' linker flag

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
```
Trying to build the R packages, `rPackages.Rsymphony` doesn't succeed, so I tried to add:
```
    Rsymphony = old.Rsymphony.overrideAttrs (attrs: {
      preConfigure = ''
        export LD_RUN_PATH="${lib.getLib pkgs.symphony}/lib/"
      '';
    });
```
but trying to build results in the following error:
```
error: builder for '/nix/store/n310bh4kfhakzdzwrccgygh4b9d5vl3n-r-Rsymphony-0.1-33.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: buildPhase
       > Running phase: checkPhase
       > Running phase: installPhase
       > * installing *source* package 'Rsymphony' ...
       > ** package 'Rsymphony' successfully unpacked and MD5 sums checked
       > ** using staged installation
       > Cannot find SYMPHONY libraries and headers.
       > See <https://projects.coin-or.org/SYMPHONY>.
       > ERROR: configuration failed for package 'Rsymphony'
       > * removing '/nix/store/hfivzzxh1pw5rgfzc53mzxshra5wixva-r-Rsymphony-0.1-33/library/Rsymphony'
       For full logs, run 'nix log /nix/store/n310bh4kfhakzdzwrccgygh4b9d5vl3n-r-Rsymphony-0.1-33.drv'.

```
Any ideas?

By the way, I don't know if this should be an issue instead of a draft PR, so let me know if I should close this and open it as an issue instead.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305301
base-commit: 77840e1a4e3bce57163c60b237483a8fef2d8731
