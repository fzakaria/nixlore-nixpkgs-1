From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Mon, 27 May 2024 03:22:59 +0000
Message-ID: <299623.c2132573011@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#issuecomment-2132573011
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To dig into this a little bit, I got myself a debuggable version of perl with
```bash
nix shell -vL --expr 'let pkgs = import (builtins.getFlake github:NixOS/nixpkgs/63d7ba59d7d67d07b60729c2fb3b2f6653ebc345) { system = "x86_64-linux"; }; in pkgs.pkgsStatic.perl.overrideAttrs { env.NIX_CFLAGS_COMPILE = "-g -O0"; dontStrip = true; }'
```

Of course, the segv doesn't happen in valgrind or gdb, but I can get a stacktrace with `machinectl gdb`:
```
#0  0x00000000005780c3 in S_regmatch (my_perl=0x7f6a271c6030, reginfo=0x7ffcd1700cb0,
    startpos=0x7f6a270a9f58 "\npackage='perl5'\npager='less'\npasscat='cat /etc/passwd'\npatchlevel='38'\npath_sep=':'\nperl=''\nperl5=''\nperl_lc_all_category_positions_init=''\nperl_lc_all_separator=''\nperl_patchlevel=''\nperl_static_inl"..., prog=0x7f6a27158684) at regexec.c:6560
#1  0x000000000056df16 in S_regtry (my_perl=0x7f6a271c6030, reginfo=0x7ffcd1700cb0, startposp=0x7ffcd1700bc8) at regexec.c:4407
#2  0x000000000056d6b7 in Perl_regexec_flags (my_perl=0x7f6a271c6030, rx=0x7f6a27145358,
    stringarg=0x7f6a270a2180 "\nAuthor=''\nCONFIG='true'\nDate='$Date'\nHeader=''\nId='$Id'\nLocker=''\nLog='$Log'\nPATCHLEVEL='38'\nPERL_API_REVISION='5'\nPERL_API_SUBVERSION='0'\nPERL_API_VERSION='38'\nPERL_CONFIG_SH='true'\nPERL_PATCHLEVEL="..., strend=0x7f6a270ac236 "",
    strbeg=0x7f6a270a2180 "\nAuthor=''\nCONFIG='true'\nDate='$Date'\nHeader=''\nId='$Id'\nLocker=''\nLog='$Log'\nPATCHLEVEL='38'\nPERL_API_REVISION='5'\nPERL_API_SUBVERSION='0'\nPERL_API_VERSION='38'\nPERL_CONFIG_SH='true'\nPERL_PATCHLEVEL="..., minend=0, sv=0x7f6a271802a0, data=0x0,
    flags=97) at regexec.c:4117
#3  0x0000000000510c62 in Perl_pp_match (my_perl=0x7f6a271c6030) at pp_hot.c:3172
#4  0x000000000063411a in Perl_runops_standard (my_perl=0x7f6a271c6030) at run.c:41
#5  0x000000000044a954 in Perl_call_sv (my_perl=0x7f6a271c6030, sv=0x7f6a271452c8, flags=4098) at perl.c:3133
#6  0x00000000004af632 in Perl_magic_methcall (my_perl=0x7f6a271c6030, sv=0x7f6a27145388, mg=0x7f6a270dd5e0, meth=0x7f6a271452c8, flags=0, argc=0)
    at mg.c:2141
#7  0x00000000004af916 in S_magic_methcall1 (my_perl=0x7f6a271c6030, sv=0x7f6a27145388, mg=0x7f6a270dd5e0, meth=0x7f6a271452c8, flags=0, n=1,
    val=0x0) at mg.c:2175
#8  0x00000000004af95e in S_magic_methpack (my_perl=0x7f6a271c6030, sv=0x7f6a27145388, mg=0x7f6a270dd5e0, meth=0x7f6a271452c8) at mg.c:2185
#9  0x00000000004afa23 in Perl_magic_getpack (my_perl=0x7f6a271c6030, sv=0x7f6a27145388, mg=0x7f6a270dd5e0) at mg.c:2198
#10 0x00000000004aa6b5 in Perl_mg_get (my_perl=0x7f6a271c6030, sv=0x7f6a27145388) at mg.c:198
#11 0x0000000000514bf9 in Perl_pp_multideref (my_perl=0x7f6a271c6030) at pp_hot.c:4032
#12 0x000000000063411a in Perl_runops_standard (my_perl=0x7f6a271c6030) at run.c:41
#13 0x000000000044a098 in S_run_body (my_perl=0x7f6a271c6030, oldscope=1) at perl.c:2812
#14 0x0000000000449a94 in perl_run (my_perl=0x7f6a271c6030) at perl.c:2727
#15 0x000000000040865e in main (argc=2, argv=0x7ffcd17016c8, env=0x7ffcd17016e0) at perlmain.c:127
```

I was trying to find out what code causes the segv but didn't get very far: `-V:ld` seems to run something like
```perl
use Config; Config::config_vars(ld)
```
but trying to trace to the code with `-d:Trace` (requires `.withPackages (ps: [ps.DevelTrace])`), it segvs in some completely different place, so I kind of doubt that "It seems to function as an interpreter though".

(At this point, I lost interest in this PR, because I found a different way to build a static qemu.)

Side note: I got myself a copy of the patched source to mess around with by adding `--keep-failed` and `installPhase = "false";`.
