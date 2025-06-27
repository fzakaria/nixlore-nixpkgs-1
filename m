From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Fri, 27 Jun 2025 11:27:35 +0000
Message-ID: <380842.rc2171701947@nixpkgs.nixlore.dev>
In-Reply-To: <380842.rc2171419964@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev> <380842.rc2171419964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#discussion_r2171701947
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -194,13 +197,16 @@ let
>            zlib
>            libxml2
>            openssl
> +          pcre2
> +          libffi

Extracted the failed log
```
building '/nix/store/bx7vzbsv2v4cckmnr8vggxlic08s4688-crystal-1.15.1.drv'...
building '/nix/store/xbsnqs7sfhz32h9sn3b3w716yx98brx9-crystal-1.16.3.drv'...
error: Cannot build '/nix/store/xbsnqs7sfhz32h9sn3b3w716yx98brx9-crystal-1.16.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/137spqg0mwvajrrffkg6sxzj93vzrrvk-crystal-1.16.3-bin
         /nix/store/n4zfrj61k8ps2f2dp8j5a0jazr8p4n7w-crystal-1.16.3
         /nix/store/y1qrfmym1alflyahq31x81d7dssi3h9a-crystal-1.16.3-lib
       Last 25 log lines:
       >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
       >       ...
       >   "_ffi_type_uint8", referenced from:
       >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
       >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
       >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
       >       ...
       >   "_ffi_type_void", referenced from:
       >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
       >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
       >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
       > ld: symbol(s) not found for architecture arm64
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       > Error: execution of command failed with exit status 1: clang "${@}" -o /private/tmp/nix-build-crystal-1.16.3.drv-0/source/.build/crystal  -rdynamic -L/nix/store/y1qrfmym1alflyahq31x81d7dssi3h9a-crystal-1.16.3-lib/crystal -L/nix/store/zbvrh6hfv81prwjvwhz4n9adv4ri7p2a-crystal-binary-1.10.1/embedded/lib `/nix/store/avn4bhd8kbcfkrc36n0ms09bihpr3cca-llvm-18.1.8-dev/bin/llvm-config --libs --system-libs --ldflags 2> /dev/null` -lc++ -L/nix/store/a84v9np6fkwvpg0s9xjz8wbpakm1w9jf-pcre2-10.44/lib -lpcre2-8 -L/nix/store/knviywb6d8s3yq5n6qavc4rj5avs0pr6-boehm-gc-8.2.8/lib -lgc -lpthread -liconv -L/nix/store/6ga2sy8vk3m7pa6a6n4zbskrhgk1x7ak-libffi-39/lib -lffi
       > make: *** [Makefile:254: .build/crystal] Error 1
       For full logs, run:
         nix log /nix/store/xbsnqs7sfhz32h9sn3b3w716yx98brx9-crystal-1.16.3.drv
error: Cannot build '/nix/store/ybbw1z8yn2cz099nqp35xxv1vks2cbnk-crystalline-0.15.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a801xyccqwmck6pklzn3vdvkclpndsri-crystalline-0.15.0
error: Cannot build '/nix/store/b6x9zhrdzcikmswbz7nngkxvrlw15rmb-shards-0.19.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x00rlz01dgv0ap91h1fxvh494vj4889i-shards-0.19.1
error: Cannot build '/nix/store/nsq52fhl0sx07ih2yh764jzpyzxzs31r-ameba-1.6.4.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/nnbf8f3znxi8xm5d089sy90x2py1bqan-ameba-1.6.4
error: Cannot build '/nix/store/wfk0ji4c41700lzchw1iyrsa1kk2737x-mint-0.24.1.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/6agl7smfgm4ayw7s8x1h8ywsymq3mh82-mint-0.24.1
error: Cannot build '/nix/store/bx7vzbsv2v4cckmnr8vggxlic08s4688-crystal-1.15.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3a1n75l1mx6lxszrlk9hb6gqm17fhwha-crystal-1.15.1-lib
         /nix/store/r5vvhbwl9dgvzwwdcxfj1g0mzsl31sfs-crystal-1.15.1-bin
         /nix/store/zhb43ygcz1j65ciw0q2sr93b2y6sbimh-crystal-1.15.1
       Last 25 log lines:
       >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
       >       ...
       >   "_ffi_type_uint8", referenced from:
       >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
       >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
       >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
       >       ...
       >   "_ffi_type_void", referenced from:
       >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
       >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
       >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
       >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
       > ld: symbol(s) not found for architecture arm64
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       > Error: execution of command failed with exit status 1: clang "${@}" -o /private/tmp/nix-build-crystal-1.15.1.drv-0/source/.build/crystal  -rdynamic -L/nix/store/3a1n75l1mx6lxszrlk9hb6gqm17fhwha-crystal-1.15.1-lib/crystal -L/nix/store/zbvrh6hfv81prwjvwhz4n9adv4ri7p2a-crystal-binary-1.10.1/embedded/lib `/nix/store/avn4bhd8kbcfkrc36n0ms09bihpr3cca-llvm-18.1.8-dev/bin/llvm-config --libs --system-libs --ldflags 2> /dev/null` -lc++ -L/nix/store/a84v9np6fkwvpg0s9xjz8wbpakm1w9jf-pcre2-10.44/lib -lpcre2-8 -L/nix/store/knviywb6d8s3yq5n6qavc4rj5avs0pr6-boehm-gc-8.2.8/lib -lgc -lpthread -liconv -lffi
       > make: *** [Makefile:246: .build/crystal] Error 1
       For full logs, run:
         nix log /nix/store/bx7vzbsv2v4cckmnr8vggxlic08s4688-crystal-1.15.1.drv
error: Cannot build '/nix/store/297v4lhqkjzdpzlgzh4lc0770w1gyhd6-ameba-ls-0.1.0.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/2lxlp9ymgfgqvlcak561ysnl6qxwaip3-ameba-ls-0.1.0
error: Cannot build '/nix/store/f7cpxwmmnw2pzvfjg3viyqqp9knmxnii-review-shell.drv'.
       Reason: 4 dependencies failed.
       Output paths:
         /nix/store/pvjdhclvpjh2znc168smaq79i249p6mp-review-shell
4 packages failed to build:
ameba ameba-ls crystalline mint
```
