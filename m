From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Sun, 11 Jan 2026 14:52:43 +0000
Message-ID: <320616.c3734682705@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3734682705
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 320616 --package libhwy` Commit: `dcc840911fcae408a45c203c9f626f3a7ea40d74`
>
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> * libhwy
>
> Error logs: `aarch64-linux`
> libhwy
> In file included from /build/source/hwy/tests/test_util-inl.h:31,
>                  from /build/source/hwy/contrib/math/math_test.cc:31,
>                  from /build/source/hwy/foreach_target.h:174,
>                  from /build/source/hwy/contrib/math/math_test.cc:28:
> /build/source/hwy/tests/test_util.h: In function 'std::string hwy::TypeName(T, size_t) [with T = float]':
> /build/source/hwy/tests/test_util.h:182:19: error: this operation requires the SVE ISA extension
>   182 |   detail::TypeName(detail::MakeTypeInfo<T>(), N, string100);
>       |   ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> /build/source/hwy/tests/test_util.h:182:19: note: you can enable SVE using the command-line option '-march', or by using the 'target' attribute or pragma
> [114/215] Building CXX object CMakeFiles/masked_arithmetic_test.dir/hwy/tests/masked_arithmetic_test.cc.o
> [115/215] Building CXX object CMakeFiles/reduction_test.dir/hwy/tests/reduction_test.cc.o
> [116/215] Building CXX object CMakeFiles/sort_test.dir/hwy/contrib/sort/sort_test.cc.o
> [117/215] Building CXX object CMakeFiles/copy_test.dir/hwy/contrib/algo/copy_test.cc.o
> [118/215] Building CXX object CMakeFiles/memory_test.dir/hwy/tests/memory_test.cc.o
> [119/215] Building CXX object CMakeFiles/transform_test.dir/hwy/contrib/algo/transform_test.cc.o
> [120/215] Building CXX object CMakeFiles/find_test.dir/hwy/contrib/algo/find_test.cc.o
> [121/215] Building CXX object CMakeFiles/shift_test.dir/hwy/tests/shift_test.cc.o
> [122/215] Building CXX object CMakeFiles/dot_test.dir/hwy/contrib/dot/dot_test.cc.o
> [123/215] Building CXX object CMakeFiles/bit_pack_test.dir/hwy/contrib/bit_pack/bit_pack_test.cc.o
> ninja: build stopped: subcommand failed.

Do you know if it was built from branch head (still on gcc-14), or branch merge (gcc-15)? If it's head I can rebase to get gcc-15.
