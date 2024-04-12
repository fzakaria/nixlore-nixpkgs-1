From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Fri, 12 Apr 2024 10:29:08 +0000
Message-ID: <302192.c2051494902@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2051494902
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was able to get it to work on my Rpi 5 by adding this:

```
    Rhisat2 = old.Rhisat2.overrideAttrs (attrs: {
      postPatch = ''
        substituteInPlace "src/Makefile" \
          --replace-fail "BITS_FLAG = -m64" "BITS_FLAG =" \
          --replace-fail "SSE_FLAG=-msse2" "SSE_FLAG="
      '';
      env = (attrs.env or { }) // {
        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -w";
      };
    });



```

but I don't know:

- how to just use this on aarch64-linux
- if this would be the most elegant way of doing it

the `NIX_CFLAGS_COMPILE` overwrite is because of this warning:

```
ERROR: compilation failed for package 'Rhisat2'
* removing '/nix/store/9gbixqccpb29hs9h4wchm8007gy917p4-r-Rhisat2-1.18.0/library/Rhisat2'
error: builder for '/nix/store/jpamm9m9dzlavzyby6iswc71vd2h6j3i-r-Rhisat2-1.18.0.drv' failed with exit code 1;
       last 10 log lines:
       > reference.cpp: In member function 'int BitPairReference::getStretch(uint32_t*, size_t, size_t, size_t) const':
       > reference.cpp:522:26: warning: variable 'origBufOff' set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-but-set-variable-Wunused-but-set-variable8;;]
       >   522 |                 uint64_t origBufOff = bufOff;
       >       |                          ^~~~~~~~~~
       > reference.cpp:516:14: warning: variable 'binarySearched' set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-but-set-variable-Wunused-but-set-variable8;;]
       >   516 |         bool binarySearched = false;
       >       |              ^~~~~~~~~~~~~~
       > make: *** [Makefile:363: hisat2-build-s] Error 1
       > ERROR: compilation failed for package 'Rhisat2'
       > * removing '/nix/store/9gbixqccpb29hs9h4wchm8007gy917p4-r-Rhisat2-1.18.0/library/Rhisat2'
       For full logs, run 'nix log /nix/store/jpamm9m9dzlavzyby6iswc71vd2h6j3i-r-Rhisat2-1.18.0.drv'.
```

so I followed the advice linked.


```
> Rhisat2::hisat2_version()
[1] "/nix/store/130gkb8vcj54g4jyp7v00xl1w4qq1cmr-r-Rhisat2-1.18.0/library/Rhisat2/hisat2 version 2.2.1"
[2] "64-bit"                                                                                           
[3] "Built on localhost"                                                                               
[4] "Fri Apr 12 10:22:13 UTC 2024"                                                                     
[5] "Compiler: gcc version 13.2.0 (GCC) "                                                              
[6] "Options: -O3   -funroll-loops -g3 -std=c++11"                                                     
[7] "Sizeof {int, long, long long, void*, size_t, off_t}: {4, 8, 8, 8, 8, 8}"
```
