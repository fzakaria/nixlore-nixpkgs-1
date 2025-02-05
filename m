From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsd2dsl: fix build
Date: Wed, 05 Feb 2025 19:31:21 +0000
Message-ID: <373762.c2637850295@nixpkgs.nixlore.dev>
In-Reply-To: <373762@nixpkgs.nixlore.dev>
References: <373762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373762#issuecomment-2637850295
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails in CI
```rust
> /build/source/tests/test-utils.h: In function 'std::vector<unsigned char> read_all_bytes(std::filesystem::__cxx11::path)':
> /build/source/tests/test-utils.h:27:10: warning: ignoring return value of 'size_t fread(void*, size_t, size_t, FILE*)' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
>    27 |     fread(res.data(), 1, res.size(), f);
>       |     ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> make[1]: *** [CMakeFiles/Makefile2:305: lib/duden/CMakeFiles/duden.dir/all] Error 2
> make[1]: *** Waiting for unfinished jobs....
> [ 82%] Linking CXX executable lingvo-tests
> [ 82%] Built target lingvo-tests
> make: *** [Makefile:136: all] Error 2
For full logs, run 'nix log /nix/store/l079xgnx6zbwxkd3zb9b32g3dji09gqv-lsd2dsl-0.6.0.drv'.
```
