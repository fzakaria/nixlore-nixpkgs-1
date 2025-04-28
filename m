From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.SynExtend: fix build
Date: Mon, 28 Apr 2025 00:28:32 +0000
Message-ID: <401696.r2797790637@nixpkgs.nixlore.dev>
In-Reply-To: <401696@nixpkgs.nixlore.dev>
References: <401696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401696#pullrequestreview-2797790637
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails for me, looks like possibly a race:
```
error: builder for '/nix/store/c19zq7088rmdymsa10630416sk84zvc3-r-SynExtend-1.20.0.drv' failed with exit code 1;
       last 25 log lines:
       > /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc -std=gnu23 -I"/nix/store/f6rlxd0cai3ldz3s25h12v6xyk0rjcld-R-4.5.0/lib/R/include" -DNDEBUG      -fopenmp -fpic  -g -O2  -c SEutils.c -o SEutils.o
       > /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc -std=gnu23 -I"/nix/store/f6rlxd0cai3ldz3s25h12v6xyk0rjcld-R-4.5.0/lib/R/include" -DNDEBUG      -fopenmp -fpic  -g -O2  -c XORRand.c -o XORRand.o
       > /nix/store/hq7kkilbwhivp4x2vpj0cby9flzh53r9-gfortran-wrapper-14-20241116/bin/gfortran  -fpic  -g -O2  -c  _fortran_tabulate.f95 -o _fortran_tabulate.o
       > /nix/store/hq7kkilbwhivp4x2vpj0cby9flzh53r9-gfortran-wrapper-14-20241116/bin/gfortran  -fpic  -g -O2  -c  _fortran_utils.f95 -o _fortran_utils.o
       > /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc -std=gnu23 -I"/nix/store/f6rlxd0cai3ldz3s25h12v6xyk0rjcld-R-4.5.0/lib/R/include" -DNDEBUG      -fopenmp -fpic  -g -O2  -c calcMIR2C.c -o calcMIR2C.o
       > /nix/store/hq7kkilbwhivp4x2vpj0cby9flzh53r9-gfortran-wrapper-14-20241116/bin/gfortran  -fpic  -g -O2  -c  cart_fort.f95 -o cart_fort.o
       > /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/cc -std=gnu23 -I"/nix/store/f6rlxd0cai3ldz3s25h12v6xyk0rjcld-R-4.5.0/lib/R/include" -DNDEBUG      -fopenmp -fpic  -g -O2  -c dendrapply.c -o dendrapply.o
       > cart_fort.f95:116:11:
       >
       >   116 |     use :: utilfuncs
       >       |           1
       > Fatal Error: Cannot open module file 'utilfuncs.mod' for reading at (1): No such file or directory
       > compilation terminated.
       > make: *** [/nix/store/f6rlxd0cai3ldz3s25h12v6xyk0rjcld-R-4.5.0/lib/R/etc/Makeconf:227: cart_fort.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > OnDiskLP.c: In function 'compressEdgeValues':
       > OnDiskLP.c:393:47: warning: format '%llu' expects argument of type 'long long unsigned int', but argument 2 has type 'uint64_t' {aka 'long unsigned int'} []
       >   393 |     error("ExoLabel can only support up to %llu nodes.", MAX_NUM_NODES);
       >       |                                            ~~~^          ~~~~~~~~~~~~~
       >       |                                               |          |
       >       |                                               |          uint64_t {aka long unsigned int}
       >       |                                               long long unsigned int
       >       |                                            %lu
       > ERROR: compilation failed for package 'SynExtend'
       > * removing '/nix/store/03bgbxyxym001ah4ccddgsk1k0qyrn93-r-SynExtend-1.20.0/library/SynExtend'
```
Disable parallel building?
