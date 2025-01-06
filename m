From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] arpack: add ISO C binding and top arpack-mpi attribute
Date: Mon, 06 Jan 2025 09:18:04 +0000
Message-ID: <367463.c2572649684@nixpkgs.nixlore.dev>
In-Reply-To: <367463@nixpkgs.nixlore.dev>
References: <367463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367463#issuecomment-2572649684
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-darwin build fails with:
> 
> ```
>        > FAILED: PARPACK/TESTS/MPI/icb_parpack_cpp
>        > : && /nix/store/l8n4jk7l60yb7jag3i17bz57s7rvf0rd-clang-wrapper-16.0.6/bin/clang++ -O3 -DNDEBUG -isysroot /nix/store/bbwmxj5wv6nh3cydiyijp80zn30q5svf-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -Wl,-search_paths_first -Wl,-headerpad_max_install_names -Wl,-flat_namespace CMakeFiles/icb_parpack_cpp.dir/PARPACK/TESTS/MPI/icb_parpack_cpp.cpp.o -o PARPACK/TESTS/MPI/icb_parpack_cpp  -Wl,-rpath,/tmp/nix-build-arpack-3.9.1.drv-1/source/build/lib  lib/libparpack.2.1.0.dylib  lib/libarpack.2.1.0.dylib  /nix/store/r6fzlf171lmmkrpc5685nd448366g2vx-blas-3/lib/libblas.dylib  /nix/store/6fp60l0lpzadh59qwy44xlbgxkwwkskx-lapack-3/lib/liblapack.dylib  /nix/store/1jlvrhcqq9sv5n2bngvnc11bg8gp2rpb-openmpi-5.0.6/lib/libmpi_usempif08.dylib  /nix/store/1jlvrhcqq9sv5n2bngvnc11bg8gp2rpb-openmpi-5.0.6/lib/libmpi_usempi_ignore_tkr.dylib  /nix/store/1jlvrhcqq9sv5n2bngvnc11bg8gp2rpb-openmpi-5.0.6/lib/libmpi_mpifh.dylib  /nix/store/1jlvrhcqq9sv5n2bngvnc11bg8gp2rpb-openmpi-5.0.6/lib/libmpi.dylib && :
>        > ld: file not found: @rpath/libquadmath.0.dylib for architecture arm64
>        > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
>        > ninja: build stopped: subcommand failed.
> ```
womp womp. linking with flat_namespace exposes a bug somewhere in our stack. this would fix it https://github.com/NixOS/nixpkgs/pull/370526 as would removing `-flat_namespace` ~or linking with `Accelerate` instead of `openblas` which pulls in `liibgfortran` which has the `@rpath` that causes the error~ libgfortran is still getting pulled in so what blas library is irrelevant-- tho linking with `Accelerate` and then having openblas pulled in via another dependency + flat_namespace = symbol conflicts.

or adding `-L${lib.getlib gfotran.cc}` to the `LDFLAGS` I think.
