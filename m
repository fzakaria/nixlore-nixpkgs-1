From: "apt-install-coffee" <apt-install-coffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libcxx
Date: Wed, 22 Jan 2025 12:29:58 +0000
Message-ID: <375745.c2607123375@nixpkgs.nixlore.dev>
In-Reply-To: <375745@nixpkgs.nixlore.dev>
References: <375745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375745#issuecomment-2607123375
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`test /libcxx/test/libcxx/transitive_includes.sh.cpp`
failed with the info:
```
# .---command stderr------------
# | Line Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
# |  contains invalid data.
# `-----------------------------
```

the failing command ran from that test was at or after:
```
// RUN: %{python} %S/transitive_includes_to_csv.py %t > %t/transitive_includes.csv
```
given transitive_includes_to_csv.py is just looking for the correct includes, my guess is that cc complaint here
```
# executed command: /nix/store/mi532slx4mmdrqg0n0gm1xdmxl28l4gz-rocm-llvm-clang-unwrapped-wrapper-6.0.2/bin/clang++ /build/source/libcxx/test/libcxx/transitive_includes.sh.cpp --target=x86_64-unknown-linux-gnu -nostdinc++ -I /build/source/runtimes/build/include/c++/v1 -I /build/source/runtimes/build/include/c++/v1 -I /build/source/libcxx/test/support -std=c++2b -Werror -Wall -Wctad-maybe-unsupported -Wextra -Wshadow -Wundef -Wunused-template -Wno-unused-command-line-argument -Wno-attributes -Wno-pessimizing-move -Wno-c++11-extensions -Wno-noexcept-type -Wno-atomic-alignment -Wno-user-defined-literals -Wno-tautological-compare -Wsign-compare -Wunused-variable -Wunused-parameter -Wunreachable-code -Wno-unused-local-typedef -D_LIBCPP_HAS_NO_PRAGMA_SYSTEM_HEADER -D_LIBCPP_ENABLE_EXPERIMENTAL -Werror=thread-safety -Wuser-defined-warnings --trace-includes -fshow-skipped-includes -fsyntax-only -DTEST_139
```
comes from transitive_includes.sh.cpp:63
```
print(f"// {RUN}: %{{cxx}} %s %{{flags}} %{{compile_flags}} --trace-includes -fshow-skipped-includes -fsyntax-only -DTEST_{i} 2> %t/header.{normalized_header}")
```

but I don't know enough about nix's 'clang-unwrapped-wrapper' to know if that's suspicious or not.
