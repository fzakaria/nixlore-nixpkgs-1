From: "phozzy" <phozzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: EVDI
Date: Wed, 25 Dec 2024 09:42:55 +0000
Message-ID: <365907.c2561756348@nixpkgs.nixlore.dev>
In-Reply-To: <365907@nixpkgs.nixlore.dev>
References: <365907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365907#issuecomment-2561756348
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kr-nn I've tried to do it as you described, but I'm still getting an error:
```
error: builder for '/nix/store/0najbwn0f1ims7f01v3njb9j54rzlz6d-evdi-1.14.7.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/linux/objpool.h:147:54: warning: comparison of integer expressions of different signedness: 'unsigned int' and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >   147 |                 if (READ_ONCE(slot->last) - head - 1 >= pool->nr_objs) {
       >       |                                                      ^~
       > In file included from /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/arch/x86/include/asm/bug.h:99,
       >                  from /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/linux/bug.h:5,
       >                  from /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/linux/fortify-string.h:6,
       >                  from /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/linux/string.h:390,
       >                  from /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/linux/dma-mapping.h:7:
       > /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/linux/objpool.h: In function '__objpool_try_add_slot':
       > /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/linux/objpool.h:203:42: warning: comparison of integer expressions of different signedness: 'uint32_t' {aka 'unsigned int'} and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >   203 |                 WARN_ON_ONCE(tail - head > pool->nr_objs);
       >       |                                          ^
       > /nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/include/asm-generic/bug.h:111:32: note: in definition of macro 'WARN_ON_ONCE'
       >   111 |         int __ret_warn_on = !!(condition);                      \
       >       |                                ^~~~~~~~~
       > make[3]: *** [/nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/Makefile:1937: /build/source/module] Error 2
       > make[2]: *** [/nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/source/Makefile:224: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/gbfks5ipfgp8gqny0yckjjkxxssgqpqp-linux-6.12.6-dev/lib/modules/6.12.6/build'
       > make[1]: *** [Makefile:87: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > make: *** Waiting for unfinished jobs....
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > make[1]: Leaving directory '/build/source/pyevdi'
       For full logs, run 'nix log /nix/store/0najbwn0f1ims7f01v3njb9j54rzlz6d-evdi-1.14.7.drv'.
```
