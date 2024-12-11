From: "phozzy" <phozzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evdi
Date: Wed, 11 Dec 2024 08:56:46 +0000
Message-ID: <344058.c2535228269@nixpkgs.nixlore.dev>
In-Reply-To: <344058@nixpkgs.nixlore.dev>
References: <344058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344058#issuecomment-2535228269
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing for me:
```
error: builder for '/nix/store/dz121fp38960m4sni20gpxqkiyjmjhq6-evdi-1.14.7.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/include/linux/bpf.h:520:23: warning: comparison of integer expressions of different signedness: 'int' and 'u32' {aka 'unsigned int'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >   520 |         for (i = 0; i < rec->cnt; i++) {
       >       |                       ^
       > In file included from /nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/include/linux/cpumask.h:17:
       > /nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/include/linux/bpf.h: In function 'bpf_map_attr_numa_node':
       > /nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/include/linux/numa.h:15:25: warning: operand of '?:' changes signedness from 'int' to '__u32' {aka 'unsigned int'} due to unsignedness of other operand [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >    15 | #define NUMA_NO_NODE    (-1)
       >       |                         ^~~~
       > /nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/include/linux/bpf.h:2561:35: note: in expansion of macro 'NUMA_NO_NODE'
       >  2561 |                 attr->numa_node : NUMA_NO_NODE;
       >       |                                   ^~~~~~~~~~~~
       > /nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/include/linux/bpf.h: In function 'bpf_tracing_ctx_access':
       > /nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/include/linux/bpf.h:2593:28: warning: comparison of integer expressions of different signedness: 'int' and 'long unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare8;;]
       >  2593 |         if (off < 0 || off >= sizeof(__u64) * MAX_BPF_FUNC_ARGS)
       >       |                            ^~
       > make[3]: *** [/nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/Makefile:1936: /build/source/module] Error 2
       > make[2]: *** [/nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/source/Makefile:224: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/00aizm25wsz61n4akcxyqpfldgndkhxb-linux-6.12.3-dev/lib/modules/6.12.3/build'
       > make[1]: *** [Makefile:87: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > make: *** Waiting for unfinished jobs....
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > make[1]: Leaving directory '/build/source/pyevdi'
```
