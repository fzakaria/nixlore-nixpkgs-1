From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpi: generate implementation-agnostic pkg-config files
Date: Sun, 17 Dec 2023 02:02:30 +0000
Message-ID: <274868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274868
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`FindMPI.cmake` seems to assume implementation-agnostic pkg-config targets to be declared via `mpi-{c,cxx,fort}.pc` files: https://gitlab.kitware.com/cmake/cmake/-/blob/2744f14db1e87f4b7f6eb6f30f7c84ea52ce4a7a/Modules/FindMPI.cmake#L1584-1592

- [ ] Consider making the `mpi` attribute a shim derivation, similar to `blas` (cf. the [code](https://github.com/NixOS/nixpkgs/blob/5c1d2b0d06241279e6a70e276397a5e40e867499/pkgs/build-support/alternatives/blas/default.nix)), that'd come with these generic `.pc` files. This would make `nativeBuildInputs = [ cmake ]; buildInputs = [ mpi ]` work regardless of the presence of `mpiexec`/`mpirun` for derivations that rely on `FindMPI.cmake`
- [ ] Consider also generating these generic files in the implementations as well (e.g. that openmpi would ship both `mpi-c.pc` and `ompi-c.pc`, one symlinking the other). This would make `nativeBuildInputs = [ cmake ]; buildInputs = [ mpich]` work as well

Note that depending on the overrides e.g. the `mpich` derivations may not produce a `bin/mpiexec`: https://gist.github.com/SomeoneSerge/d503276732f12980c5626cfecb56e3a2#file-badmpichasan-log-L1682 (logs from [`nix build https://gist.github.com/SomeoneSerge/1a801e06006ba4ca286ce649760e4120/archive/b28d189ffca3fa2d2212731eeaae027c295bb031.zip#badMpichAsan`](https://gist.github.com/SomeoneSerge/1a801e06006ba4ca286ce649760e4120#file-flake-nix-L52-L59))

Cf. also https://gitlab.kitware.com/cmake/cmake/-/issues/25529

CC @markuskowa, @posch, @ShamrockLee, @luzpaz. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274868
