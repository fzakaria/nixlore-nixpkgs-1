From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Sun, 29 Jun 2025 15:38:39 +0000
Message-ID: <380842.c3016796948@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#issuecomment-3016796948
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears the AArch64 build is still failing. I'm unsure why. 🙇
>
> Please ensure the CI and build states are clean before requesting a review; the treefmt check failed again. I don't have an ARM macOS device and can only test on GHA, which you can also do. 🙏
>
> ```
> copying path '/nix/store/rc2ghg881pd2j4np3jq8plk7vdavx1xh-stdenv-darwin' from 'https://cache.nixos.org/'...
> building '/nix/store/rz18l47vfwn8gc0hadr6llndjka9cxlj-crystal-1.15.1.drv'...
> building '/nix/store/fkh17bi1pgd8dh9qw1ys4hzzg5jy0znv-crystal-1.16.3.drv'...
> error: Cannot build '/nix/store/fkh17bi1pgd8dh9qw1ys4hzzg5jy0znv-crystal-1.16.3.drv'.
>        Reason: builder failed with exit code 2.
>        Output paths:
>          /nix/store/154avj416wva5fppg7jb7njv44r7g4d5-crystal-1.16.3-lib
>          /nix/store/73hawpdx42js7cwl5x3f8s2pkf6d8cfv-crystal-1.16.3
>          /nix/store/w9xahlpc90hxnbs388skkgr5v8fafgy6-crystal-1.16.3-bin
>        Last 25 log lines:
>        >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
>        >       ...
>        >   "_ffi_type_uint8", referenced from:
>        >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
>        >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
>        >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
>        >       ...
>        >   "_ffi_type_void", referenced from:
>        >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
>        >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
>        >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
>        > ld: symbol(s) not found for architecture arm64
>        > clang: error: linker command failed with exit code 1 (use -v to see invocation)
>        > Error: execution of command failed with exit status 1: clang "${@}" -o /private/tmp/nix-build-crystal-1.16.3.drv-0/source/.build/crystal  -rdynamic -L/nix/store/154avj416wva5fppg7jb7njv44r7g4d5-crystal-1.16.3-lib/crystal -L/nix/store/zbvrh6hfv81prwjvwhz4n9adv4ri7p2a-crystal-binary-1.10.1/embedded/lib `/nix/store/avn4bhd8kbcfkrc36n0ms09bihpr3cca-llvm-18.1.8-dev/bin/llvm-config --libs --system-libs --ldflags 2> /dev/null` -lc++ -L/nix/store/a84v9np6fkwvpg0s9xjz8wbpakm1w9jf-pcre2-10.44/lib -lpcre2-8 -L/nix/store/knviywb6d8s3yq5n6qavc4rj5avs0pr6-boehm-gc-8.2.8/lib -lgc -lpthread -liconv -lffi
>        > make: *** [Makefile:254: .build/crystal] Error 1
>        For full logs, run:
>          nix log /nix/store/fkh17bi1pgd8dh9qw1ys4hzzg5jy0znv-crystal-1.16.3.drv
> error: Cannot build '/nix/store/bfbq72b16g1aiv2mjazbjj2b779qhdf4-crystalline-0.15.0.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/k4y9zfs227h8w91fi2c5bw3ai69wy11w-crystalline-0.15.0
> error: Cannot build '/nix/store/b7br4lda1wn0zr9faf0vqr3nc892qi4v-shards-0.19.1.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/2gfxb4ad67685v1rrlz856xrpkhfpiss-shards-0.19.1
> error: Cannot build '/nix/store/3z13cp2aanfada5ramgfhm4s1lvmg4mp-ameba-1.6.4.drv'.
>        Reason: 2 dependencies failed.
>        Output paths:
>          /nix/store/9x7arzazjj3xwr0b8nhsp6fq5hiaq4qv-ameba-1.6.4
> error: Cannot build '/nix/store/2n75x29hwz3xaby5x8cfiypdc8qrwi2g-mint-0.24.1.drv'.
>        Reason: 2 dependencies failed.
>        Output paths:
>          /nix/store/k8wdf39r5jxrjmmarb4zfwbi6447mm4d-mint-0.24.1
> error: Cannot build '/nix/store/rz18l47vfwn8gc0hadr6llndjka9cxlj-crystal-1.15.1.drv'.
>        Reason: builder failed with exit code 2.
>        Output paths:
>          /nix/store/5jj50v12zhynb4i6bmcmw1mkrxhgkq88-crystal-1.15.1-lib
>          /nix/store/ansyz6qzjjf5n8zd5z03d7ja1k3z2wfr-crystal-1.15.1-bin
>          /nix/store/j01qdrc0a8pjbqdqq48a4c008rkyp895-crystal-1.15.1
>        Last 25 log lines:
>        >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
>        >       ...
>        >   "_ffi_type_uint8", referenced from:
>        >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
>        >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
>        >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::EnumType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::IntegerType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
>        >       ...
>        >   "_ffi_type_void", referenced from:
>        >       _*Crystal::Repl::Compiler#visit<Crystal::Call>:Bool in _main.o
>        >       _*Crystal::ProcInstanceType#ffi_call_interface:Crystal::FFI::CallInterface in _main.o
>        >       _*Crystal::StaticArrayInstanceType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::TypeDefType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::NonGenericClassType#ffi_type:Crystal::FFI::Type in _main.o
>        >       _*Crystal::Type+@Crystal::Type#ffi_arg_type:Crystal::FFI::Type in _main.o
>        > ld: symbol(s) not found for architecture arm64
>        > clang: error: linker command failed with exit code 1 (use -v to see invocation)
>        > Error: execution of command failed with exit status 1: clang "${@}" -o /private/tmp/nix-build-crystal-1.15.1.drv-0/source/.build/crystal  -rdynamic -L/nix/store/5jj50v12zhynb4i6bmcmw1mkrxhgkq88-crystal-1.15.1-lib/crystal -L/nix/store/zbvrh6hfv81prwjvwhz4n9adv4ri7p2a-crystal-binary-1.10.1/embedded/lib `/nix/store/avn4bhd8kbcfkrc36n0ms09bihpr3cca-llvm-18.1.8-dev/bin/llvm-config --libs --system-libs --ldflags 2> /dev/null` -lc++ -L/nix/store/a84v9np6fkwvpg0s9xjz8wbpakm1w9jf-pcre2-10.44/lib -lpcre2-8 -L/nix/store/knviywb6d8s3yq5n6qavc4rj5avs0pr6-boehm-gc-8.2.8/lib -lgc -lpthread -liconv -lffi
>        > make: *** [Makefile:246: .build/crystal] Error 1
>        For full logs, run:
>          nix log /nix/store/rz18l47vfwn8gc0hadr6llndjka9cxlj-crystal-1.15.1.drv
> error: Cannot build '/nix/store/5fdpcs7nz989i6j2g92plixjr9pfkbsp-ameba-ls-0.1.0.drv'.
>        Reason: 2 dependencies failed.
>        Output paths:
>          /nix/store/f7gjgzrahc19qdfmjcd85f0407sv[577](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/15955581052/job/45001416435#step:10:578)4-ameba-ls-0.1.0
> error: Cannot build '/nix/store/cjbf9xkw8fg2vzrd5z70mca5pyk643r6-review-shell.drv'.
>        Reason: 4 dependencies failed.
>        Output paths:
>          /nix/store/fs9lqhv5iqm5p6sksqrg5hmlksx048l4-review-shell
> ```
Hmm, I did nixfmt, I don't know why treefmt failing
