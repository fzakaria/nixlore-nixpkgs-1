From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.selectolax: init at 0.3.28
Date: Mon, 24 Mar 2025 11:35:09 +0000
Message-ID: <392520.c2747818933@nixpkgs.nixlore.dev>
In-Reply-To: <392520@nixpkgs.nixlore.dev>
References: <392520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392520#issuecomment-2747818933
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fetchFromGitHub is preferred unless there is a compelling reason to use Pypi.

Well, somehow I can't manage to make git submodules to be available on
`buildPhase`. Pypi serves them in the tarball therefore it builds. Changing
`src` with

```nix
src = fetchFromGitHub {
  owner = "rushter";
  repo = "selectolax";
  tag = "v${version}";
  hash = "sha256-41KVec4LPWJitmJgmv4D2DHwanZl4LVoFk//rUv2rMU=";
  fetchSubmodules = true;
};
```

fails the build

```sh
error: builder for '/nix/store/284y1xz65s48zvgpfmsf1yfx4brnhw6b-python3.12-selectolax-0.3.28.drv' failed with exit code 1;
       last 25 log lines:
       > creating build/lib.linux-x86_64-cpython-312/selectolax/lexbor
       > copying selectolax/lexbor/attrs.pxi -> build/lib.linux-x86_64-cpython-312/selectolax/lexbor
       > copying selectolax/lexbor/node.pxi -> build/lib.linux-x86_64-cpython-312/selectolax/lexbor
       > copying selectolax/lexbor/selection.pxi -> build/lib.linux-x86_64-cpython-312/selectolax/lexbor
       > copying selectolax/lexbor/util.pxi -> build/lib.linux-x86_64-cpython-312/selectolax/lexbor
       > creating build/lib.linux-x86_64-cpython-312/selectolax/modest
       > copying selectolax/modest/node.pxi -> build/lib.linux-x86_64-cpython-312/selectolax/modest
       > copying selectolax/modest/selection.pxi -> build/lib.linux-x86_64-cpython-312/selectolax/modest
       > copying selectolax/modest/util.pxi -> build/lib.linux-x86_64-cpython-312/selectolax/modest
       > running build_ext
       > building 'selectolax.parser' extension
       > creating build/temp.linux-x86_64-cpython-312/selectolax
       > gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/ll9dm3r87v4r46a0km0zck4968m60vys-libxcrypt-4.4.38/include -fPIC -Imodest/include/ -I/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/include/python3.12 -c selectolax/parser.c -o build/temp.linux-x86_64-cpython-312/selectolax/parser.o -DMODEST_BUILD_OS=Linux -DMyCORE_OS_Linux -DMODEST_PORT_NAME=posix -DMyCORE_BUILD_WITHOUT_THREADS=YES -DMyCORE_BUILD_DEBUG=NO -pedantic -fPIC -Wno-unused-variable -Wno-unused-function -std=c99 -O2
       > selectolax/parser.c: In function ‘__Pyx__IsSameCFunction’:
       > selectolax/parser.c:851:73: warning: ISO C forbids conversion of object pointer to function pointer type [-Wpedantic]
       >   851 |     return PyCFunction_Check(func) && PyCFunction_GET_FUNCTION(func) == (PyCFunction) cfunc;
       >       |                                                                         ^
       > selectolax/parser.c: At top level:
       > selectolax/parser.c:1269:10: fatal error: myhtml/myhtml.h: No such file or directory
       >  1269 | #include "myhtml/myhtml.h"
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > error: command '/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/gcc' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/284y1xz65s48zvgpfmsf1yfx4brnhw6b-python3.12-selectolax-0.3.28.drv'.
```

This error also occurs on a fresh clone of the repo tried to build with a flake.
Built succeeds after initializing the submodules imperatively

```sh
git submodule update --init lexbor modest
nix build ".?submodules=1#default"
```

I'm currently looking into how to bake these into the derivation. Let me know
if you have a suggestion.
