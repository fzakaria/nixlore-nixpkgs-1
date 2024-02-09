From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Fri, 09 Feb 2024 12:52:22 +0000
Message-ID: <285233.c1935877080@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1935877080
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding resholve has regressed musl:

```
error: builder for '/nix/store/fdm873qiwil3jfjbh393b4m1ia7grhpj-python2.7-oildev-unstable-2021-07-14.drv' failed with exit code 1;
       last 10 log lines:
       > asdl/examples/demo_lib.asdl -> (asdl_main) -> _devbuild/gen/demo_lib_asdl.py
       > asdl/examples/typed_demo.asdl -> (asdl_main) -> _devbuild/gen/typed_demo_asdl.py
       > asdl/examples/shared_variant.asdl -> (asdl_main) -> _devbuild/gen/shared_variant_asdl.py
       > asdl/examples/typed_arith.asdl -> (asdl_main) -> _devbuild/gen/typed_arith_asdl.py
       > oil_lang/grammar.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/grammar{.marshal,_nt.py}
       > tools/find/find.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/find{.marshal,_nt.py}
       > mycpp/examples/arith.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/arith{.marshal,_nt.py}
       >   (pyext/setup_libc.py) -> libc.so
       > FATAL: FAIL _test/unit/pyext/libc_test.py.log
       > /nix/store/n99inhp80fcyvrk21fmix5q9165f6rvj-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/fdm873qiwil3jfjbh393b4m1ia7grhpj-python2.7-oildev-unstable-2021-07-14.drv'.
```

Do we really need Python 2 in the build closure for such a hot package?
