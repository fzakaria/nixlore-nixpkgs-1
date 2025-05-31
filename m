From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: apply patch for CVE-2025-40909
Date: Sat, 31 May 2025 11:19:46 +0000
Message-ID: <412233.c2924991954@nixpkgs.nixlore.dev>
In-Reply-To: <412233@nixpkgs.nixlore.dev>
References: <412233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412233#issuecomment-2924991954
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this change broke cross compilation (to riscv64-linux at least):
```
patching file installperl
make[1]: Leaving directory '/build/perl-5.40.0'
make miniperl
make[1]: Entering directory '/build/perl-5.40.0'
gcc -DPERL_CORE -DUSE_CROSS_COMPILE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fwrapv -fno-strict-aliasing -c -o miniperlmain.host.o miniperlmain.c
In file included from perl.h:49,
                 from miniperlmain.c:57:
xconfig.h:114:3: error: invalid preprocessing directive #HAS_FDOPENDIR
  114 | # HAS_FDOPENDIR         /**/
      |   ^~~~~~~~~~~~~
In file included from perl.h:7874:
sv_inline.h:566:1: warning: 'always_inline' function might not be inlinable unless also declared 'inline' [-Wattributes]
  566 | Perl_SvPVXtrue(pTHX_ SV *sv)
      | ^~~~~~~~~~~~~~
sv_inline.h:536:1: warning: 'always_inline' function might not be inlinable unless also declared 'inline' [-Wattributes]
  536 | Perl_newSV_type_mortal(pTHX_ const svtype type)
      | ^~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:114: miniperlmain.host.o] Error 1
make[1]: Leaving directory '/build/perl-5.40.0'
make: *** [Makefile:85: all] Error 2
```

https://hydra.ztier.in/build/11657/nixlog/684

With 88c1caa7d016c401082a44979bfde7e5e276048f reverted `pkgsCross.riscv64.perl` builds
