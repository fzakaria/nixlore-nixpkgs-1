From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] poppler: format, add dependency for glib-mkenums to fix cross building
Date: Tue, 19 Nov 2024 17:48:33 +0000
Message-ID: <357344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357344
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-building poppler is broken:
```
nix build .#pkgsCross.aarch64-multiplatform.poppler
error: builder for '/nix/store/xkgfqac2i1wz692ijvhqrb06gd2y2hba-poppler-glib-aarch64-unknown-linux-gnu-24.02.0.drv' failed with exit code 1;
       last 25 log lines:
       > [136/184] Building CXX object cpp/CMakeFiles/poppler-cpp.dir/poppler-document.cpp.o
       > [137/184] Building CXX object cpp/CMakeFiles/poppler-cpp.dir/poppler-toc.cpp.o
       > [138/184] Building CXX object test/CMakeFiles/cairo-thread-test.dir/__/poppler/CairoRescaleBox.cc.o
       > [139/184] Building CXX object test/CMakeFiles/pdf-fullrewrite.dir/__/utils/parseargs.cc.o
       > [140/184] Building CXX object cpp/CMakeFiles/poppler-cpp.dir/poppler-page.cpp.o
       > [141/184] Building CXX object CMakeFiles/poppler.dir/poppler/PSOutputDev.cc.o
       > [142/184] Building CXX object test/CMakeFiles/image-embedding.dir/__/utils/parseargs.cc.o
       > [143/184] Building CXX object cpp/tests/CMakeFiles/poppler-dump.dir/__/__/utils/parseargs.cc.o
       > [144/184] Linking CXX shared library libpoppler.so.134.0.0
       > [145/184] Creating library symlink libpoppler.so.134 libpoppler.so
       > [146/184] Generating poppler-enums.h
       > FAILED: glib/poppler-enums.h /build/poppler-24.02.0/build/glib/poppler-enums.h
       > cd /build/poppler-24.02.0/glib && /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3 GLIB2_MKENUMS-NOTFOUND --template poppler-enums.h.template poppler-action.h poppler-date.h poppler-document.h poppler-page.h poppler-attachment.h poppler-form-field.h poppler-annot.h poppler-layer.h poppler-movie.h poppler-media.h poppler.h poppler-structure-element.h > /build/poppler-24.02.0/build/glib/poppler-enums.h
       > /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3: can't open file '/build/poppler-24.02.0/glib/GLIB2_MKENUMS-NOTFOUND': [Errno 2] No such file or directory
       > [147/184] Building CXX object test/CMakeFiles/perf-test.dir/perf-test.cc.o
       > [148/184] Linking CXX shared library cpp/libpoppler-cpp.so.0.11.0
       > [149/184] Building CXX object cpp/tests/CMakeFiles/poppler-render.dir/__/__/utils/parseargs.cc.o
       > [150/184] Building CXX object test/CMakeFiles/image-embedding.dir/image-embedding.cc.o
       > [151/184] Building CXX object cpp/tests/CMakeFiles/poppler-render.dir/poppler-render.cpp.o
       > [152/184] Building CXX object test/CMakeFiles/pdf-fullrewrite.dir/pdf-fullrewrite.cc.o
       > [153/184] Building CXX object cpp/tests/CMakeFiles/poppler-dump.dir/poppler-dump.cpp.o
       > [154/184] Building CXX object test/CMakeFiles/cairo-thread-test.dir/__/poppler/CairoFontEngine.cc.o
       > [155/184] Building CXX object test/CMakeFiles/cairo-thread-test.dir/cairo-thread-test.cc.o
       > [156/184] Building CXX object test/CMakeFiles/cairo-thread-test.dir/__/poppler/CairoOutputDev.cc.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/xkgfqac2i1wz692ijvhqrb06gd2y2hba-poppler-glib-aarch64-unknown-linux-gnu-24.02.0.drv'.
```
This PR adds the missing dependency on `glib-mkenums`.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357344
base-commit: c106fbf8e353785135deff83f9001b613092ceb9
