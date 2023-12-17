From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpi: verify FindMPI.cmake and pkg-config support
Date: Sun, 17 Dec 2023 02:15:25 +0000
Message-ID: <274871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274871
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ensure that mpich and openmpi, as distributed by Nixpkgs, work smoothly both with `pkg-config` and with `FindMPI.cmake`

- [ ] https://github.com/NixOS/nixpkgs/issues/274868
- [ ] Unbreak cmake's `pkg_check_modules(... IMPORTED_TARGET opmi-c)` (&c): https://discourse.cmake.org/t/issues-with-opmi-cxx-pc-s-ldflags-and-pkg-check-modules-imported-target/9651, https://github.com/open-mpi/ompi/issues/12194
- [ ] Ensure that `FindMPI.cmake` doesn't just rely on the location of `mpiexec` and the wrappers, but can e.g. utilize the pkg-config info. This is important if we hope at some point to split the binaries (like mpicc) into separate outputs, thus removing gcc/gfortran from the libraries' runtime closures
- [ ] Figure out why `--enable-g=asan` [makes](https://gist.github.com/SomeoneSerge/d503276732f12980c5626cfecb56e3a2#file-badmpichasan-log-L1682) ([repro](https://gist.github.com/SomeoneSerge/1a801e06006ba4ca286ce649760e4120#file-flake-nix-L52-L59)) `mpich` produce an output without the wrappers and without mpiexec
- [ ] Ensure `FindMPI.cmake`'s configure-time checks pass. Currently, `FindMPI.cmake`'s tests, which set `MPI_C_WORKS`/`MPI_CXX_WORKS`, appear to silently break when using mpich/openmpi built with `-fsanitize=address`: https://gist.github.com/SomeoneSerge/d503276732f12980c5626cfecb56e3a2#file-bad-log-L1051. The test is defined by [`_MPI_check_lang_works`](https://gitlab.kitware.com/cmake/cmake/-/blob/2744f14db1e87f4b7f6eb6f30f7c84ea52ce4a7a/Modules/FindMPI.cmake#L1289-1328). This may have to do with the memory leaks and SIGSEGVs mentioned in https://github.com/NixOS/nixpkgs/issues/274584, but I cannot confirm this yet
- [ ] Asses the cross-compilation story to see how far the mpi libraries are from the general Nixpkgs level

This issue is concerned with hardening the configuration and build phases, which is in contrast to the parallel https://github.com/NixOS/nixpkgs/issues/274584

CC @markuskowa, @posch, @ShamrockLee, @luzpaz.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274871
