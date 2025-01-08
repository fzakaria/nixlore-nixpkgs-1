From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.74.6 -> 2.77.3
Date: Wed, 08 Jan 2025 10:28:14 +0000
Message-ID: <368503.c2577327547@nixpkgs.nixlore.dev>
In-Reply-To: <368503@nixpkgs.nixlore.dev>
References: <368503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368503#issuecomment-2577327547
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building this now.
For some reason, it's trying to build csound, and failing:
```
csound> [ 11%] Building C object CMakeFiles/csound64.dir/Engine/fgens.c.o
csound> /build/source/Opcodes/OSC.c: In function 'OSC_handler':
csound> /build/source/Opcodes/OSC.c:551:31: error: passing argument 1 of 'lo_blobsize' from incompatible pointer type [-Wincompatible-pointer-types]
csound>   551 |                   lo_blobsize((lo_blob*)argv[i]);
csound>       |                               ^~~~~~~~~~~~~~~~~
csound>       |                               |
csound>       |                               struct lo_blob_ **
csound> In file included from /nix/store/zky910y4gki1bjjd3ma7n6cx6mc1v4hm-liblo-0.32/include/lo/lo.h:32,
csound>                  from /build/source/Opcodes/OSC.c:34:
csound> /nix/store/zky910y4gki1bjjd3ma7n6cx6mc1v4hm-liblo-0.32/include/lo/lo_lowlevel.h:1065:30: note: expected 'lo_blob' {aka 'struct lo_blob_ *'} but argument is of type 'struct lo_blob_ **'
csound>  1065 | uint32_t lo_blobsize(lo_blob b);
csound>       |                      ~~~~~~~~^
csound> /build/source/Opcodes/OSC.c: In function 'OSC_list_init':
csound> /build/source/Opcodes/OSC.c:790:47: error: passing argument 4 of 'lo_server_thread_add_method' from incompatible pointer type [-Wincompatible-pointer-types]
csound>   790 |                                               OSC_handler, p->port);
csound>       |                                               ^~~~~~~~~~~
csound>       |                                               |
csound>       |                                               int32_t (*)(const char *, const char *, lo_arg **, int32_t,  void *, void *) {aka int (*)(const char *, const char *, lo_arg **, int,  void *, void *)}
csound> In file included from /nix/store/zky910y4gki1bjjd3ma7n6cx6mc1v4hm-liblo-0.32/include/lo/lo.h:33:
csound> /nix/store/zky910y4gki1bjjd3ma7n6cx6mc1v4hm-liblo-0.32/include/lo/lo_serverthread.h:151:72: note: expected 'lo_method_handler' {aka 'int (*)(const char *, const char *, lo_arg **, int,  struct lo_message_ *, void *)'} but argument is of type 'int32_t (*)(const char *, const char *, lo_arg **, int32_t,  void *, void *)' {aka 'int (*)(const char *, const char *, lo_arg **, int,  void *, void *)'}
csound>   151 |                                const char *typespec, lo_method_handler h,
csound>       |                                                      ~~~~~~~~~~~~~~~~~~^
csound> /build/source/Opcodes/OSC.c: In function 'OSC_alist_init':
csound> /build/source/Opcodes/OSC.c:1070:47: error: passing argument 4 of 'lo_server_thread_add_method' from inccsound>       |                                               |
csound>       |                                               int32_t (*)(const char *, const char *, lo_arg **, int32_t,  void *, void *) {aka int (*)(const char *, const char *, lo_arg **, int,  void *, void *)}
csound> /nix/store/zky910y4gki1bjjd3ma7n6cx6mc1v4hm-liblo-0.32/include/lo/lo_serverthread.h:151:72: note: expected 'lo_method_handler' {aka 'int (*)(const char *, const char *, lo_arg **, int,  struct lo_message_ *, void *)'} but argument is of type 'int32_t (*)(const char *, const char *, lo_arg **, int32_t,  void *, void *)' {aka 'int (*)(const char *, const char *, lo_arg **, int,  void *, void *)'}
csound>   151 |                                const char *typespec, lo_method_handler h,
csound>       |                                                      ~~~~~~~~~~~~~~~~~~^
csound> make[2]: *** [Opcodes/CMakeFiles/osc.dir/build.make:76: Opcodes/CMakeFiles/osc.dir/OSC.c.o] Error 1
csound> make[1]: *** [CMakeFiles/Makefile2:994: Opcodes/CMakeFiles/osc.dir/all] Error 2
csound> make[1]: *** Waiting for unfinished jobs....
csound> [ 12%] Building C object CMakeFiles/csound64.dir/Engine/insert.c.o
```
I'll keep you updated about the rest of the build, I just wanted to report this already, in case the build output is bigger than my scrollback-buffer.
