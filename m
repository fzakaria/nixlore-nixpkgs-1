From: "Paul-Roux-Phys" <Paul-Roux-Phys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clisp
Date: Wed, 22 Jan 2025 11:32:06 +0000
Message-ID: <375616.c2606997467@nixpkgs.nixlore.dev>
In-Reply-To: <375616@nixpkgs.nixlore.dev>
References: <375616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375616#issuecomment-2606997467
X-GitHub-Login: Paul-Roux-Phys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, got an error after updating my system's flake.
Here is the log on my system:
```
> /private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/linkkit/clisp.h:6370:140: note: expanded from macro 'LISPFUN_F'
       >  6370 | #define LISPFUN_F(name,sec,req_count,opt_count,rest_flag,key_flag,key_count,keywords)  { { gcv_nullobj }, 8UL,0UL,2UL,0x18UL, gcv_nullobj, gcv_nullobj, (lisp_function_t)(&C_##name), 0, req_count, opt_count, (uintB)subr_##rest_flag, (uintB)subr_##key_flag, key_count, sec, 0},
       >       |                                                                                                                                            ^~~~~~~~~~~
       > /private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/linkkit/clisp.h:2749:51: note: expanded from macro 'gcv_nullobj'
       >  2749 | #define gcv_nullobj  (gcv_object_t)(((UBYTE*)((0))+((oint)(tint)((0))<<40)))
       >       |                                      ~~~~~~~~~~~~~^
       > /private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/modules/rawsock/rawsock.c:1894:48: warning: unused parameter 'module' [-Wunused-parameter]
       >  1894 | void module__rawsock__fini_function (module_t* module)
       >       |                                                ^
       > 127 warnings generated.
       > ln -s /private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/modules/rawsock/preload.lisp .
       > make[1]: Leaving directory '/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/rawsock'
       > rm -rf full
       > rm -rf dynmod; mkdir dynmod
       > MAKE=make CLISP="/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/clisp  -E UTF-8 -Emisc 1:1 -norc" ./clisp-link add base full asdf pcre rawsock || (rm -rf full ; exit 1)
       > make[1]: Entering directory '/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/asdf'
       > make[1]: Nothing to be done for 'clisp-module'.
       > make[1]: Leaving directory '/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/asdf'
       > make[1]: Entering directory '/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/pcre'
       > make[1]: Nothing to be done for 'clisp-module'.
       > make[1]: Leaving directory '/private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/pcre'
       > clang -dynamiclib -undefined dynamic_lookup -no_fixup_chains -o /private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/dynmod/lib-pcre.dylib cpcre.o -lpcre -g -O2 -W -Wswitch -Wcomment -Wpointer-arith -Wreturn-type -Wmissing-declarations -Wimplicit -Wno-sign-compare -Wno-format-nonliteral -Wno-shift-negative-value -O -fwrapv -fno-strict-aliasing -DUNIX_BINARY_DISTRIB -DNO_ASM -DENABLE_UNICODE -DDYNAMIC_MODULES -fno-common -DPIC -install_name /lib-pcre.dylib
       > clang: error: unknown argument: '-no_fixup_chains'
       > ./clisp-link: failed in /private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/full
       > make: *** [Makefile:2358: full] Error 1
```
This is on x86_64_darwin, macOS 12.7.4.

Apologies if this is a useless comment.
