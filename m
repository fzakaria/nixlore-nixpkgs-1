From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 08:10:26 +0000
Message-ID: <389036.c2716995370@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2716995370
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is a typical wrapper-data example on darwin platform
```
$ cat mpicc-wrapper-data.txt
# There can be multiple blocks of configuration data, chosen by
# compiler flags (using the compiler_args key to chose which block
# should be activated.  This can be useful for multilib builds.  See the
# multilib page at:
#    https://github.com/open-mpi/ompi/wiki/compilerwrapper3264
# for more information.

project=Open MPI
project_short=OMPI
version=5.0.6
language=C
compiler_env=CC
compiler_flags_env=CFLAGS
compiler=clang
preprocessor_flags=-I${includedir}
compiler_flags_prefix=
compiler_flags=
linker_flags=-L${libdir}
linker_flags_static=
libs=-lmpi
libs_static=
dyn_lib_file=libmpi.dylib
static_lib_file=libmpi.a
required_file=
includedir=${includedir}
libdir=${libdir}
```

with this pr, the warpper-data.txt file will be fixed to 
```
# There can be multiple blocks of configuration data, chosen by
# compiler flags (using the compiler_args key to chose which block
# should be activated.  This can be useful for multilib builds.  See the
# multilib page at:
#    https://github.com/open-mpi/ompi/wiki/compilerwrapper3264
# for more information.

project=Open MPI
project_short=OMPI
version=5.0.6
language=C
compiler_env=CC
compiler_flags_env=CFLAGS
compiler=/nix/store/0jd4fjnnrfz0dfxbc5lgfyxjfay73i77-clang-wrapper-19.1.7/bin/clang
preprocessor_flags=-I${includedir}
compiler_flags_prefix=
compiler_flags= 
linker_flags=-L${libdir}
linker_flags_static=
libs=-lmpi
libs_static=
dyn_lib_file=libmpi.dylib
static_lib_file=libmpi.a
required_file=
includedir=${includedir}
libdir=${libdir}
```
