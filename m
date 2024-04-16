From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gildas
Date: Tue, 16 Apr 2024 10:32:41 +0000
Message-ID: <304516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304516
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. `NIXPKGS_ALLOW_BROKEN=1 nix-build -I . -A gildas`

### Build log

```
mkdir /private/tmp/nix-build-gildas-20230801_a.drv-0/gildas-src-aug23a/integ/demo
cpp -P -traditional -C -DIEEE="ieee" -DBITS64="bits64" -DMACHINE=arm64 -DDARWIN="darwin"  -ffreestanding -DGFORTRAN="gfortran" -DGFORTRAN_VERSION="1230" -DCFITSIO="yes" -DATM2009="atm2009" -DPNG="yes" -DGAG_USE_GTK -DGAG_USE_OPENMP -DGAG_USE_POSIX -DGAG_USE_PYTHON -DGAG_USE_UNDERSCORE    hlp2tex.f90 > built/arm64-darwin-gfortran-openmp/hlp2tex.f90
gfortran -c  -fimplicit-none  -I./ -I./built/arm64-darwin-gfortran-openmp -I/private/tmp/nix-build-gildas-20230801_a.drv-0/gildas-src-aug23a/integ/arm64-darwin-gfortran-openmp/include  -J./built/arm64-darwin-gfortran-openmp -pipe -fno-backslash -fno-range-check -w   -fno-second-underscore -fPIC -fopenmp -O built/arm64-darwin-gfortran-openmp/hlp2tex.f90 -o built/arm64-darwin-gfortran-openmp/hlp2tex.o
clang-16: error: no input files
```

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304516
