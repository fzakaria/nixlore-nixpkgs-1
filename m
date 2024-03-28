From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Thu, 28 Mar 2024 01:32:58 +0000
Message-ID: <299623.c2024242245@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#issuecomment-2024242245
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the patch applying cleanly, the error still persists:

Error log
```
error: builder for '/nix/store/yc75djfdw129399igyshacynhk7zsfnf-perl-static-x86_64-unknown-linux-musl-5.38.2.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/826v1ayjaayg7j61c8mndfqmh110dxa6-x86_64-unknown-linux-musl-binutils-2.41/bin/x86_64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_set_ANYOF_arg':
       > re_comp.c:(.text+0xb020): multiple definition of `Perl_set_ANYOF_arg'; libperl.a(regcomp.o):regcomp.c:(.text+0x8160): first defined here
       > /nix/store/826v1ayjaayg7j61c8mndfqmh110dxa6-x86_64-unknown-linux-musl-binutils-2.41/bin/x86_64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_get_ANYOFM_contents':
       > re_comp.c:(.text+0xcf50): multiple definition of `Perl_get_ANYOFM_contents'; libperl.a(regcomp.o):regcomp.c:(.text+0x9d70): first defined here
       > /nix/store/826v1ayjaayg7j61c8mndfqmh110dxa6-x86_64-unknown-linux-musl-binutils-2.41/bin/x86_64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_get_ANYOFHbbm_contents':
       > re_comp.c:(.text+0xd020): multiple definition of `Perl_get_ANYOFHbbm_contents'; libperl.a(regcomp.o):regcomp.c:(.text+0x9e40): first defined here
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:154: perl] Error 1
       > make[1]: Leaving directory '/build/perl-5.38.2'
       > make: *** [Makefile:87: all] Error 2
       For full logs, run 'nix log /nix/store/yc75djfdw129399igyshacynhk7zsfnf-perl-static-x86_64-unknown-linux-musl-5.38.2.drv'.
```
I'll need to further investigate upstream what else can be done
