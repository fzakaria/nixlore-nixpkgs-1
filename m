From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Thu, 09 Nov 2023 18:54:38 +0000
Message-ID: <266172.c1804402543@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1804402543
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect the root cause is that Darwin's `libcxx` doesn't have `isLLVM=true` even though it is LLVM-based:

As I understand it, Darwin is not `isLLVM` because it doesn’t use enough of the toolchain. Historically, it used clang and libc++. That was it pretty much it. This release (23.11), it’s also using whatever LLVM tools that are drop-in replacements for those from cctools, but that excludes several due to limited compatibility. In particular, it’s not using lld because lld isn’t fully capable of replacing ld64. I’d like to explore using lld 18 at least to build the stdenv for 24.11, but I’m still not sure whether it will be compatible enough to be the default linker on Darwin. (The fact that ld-prime is also not very compatible may encourage people to be more flexible about linking on Darwin, but that remains to be seen.)

> https://github.com/NixOS/nixpkgs/blob/ab5d8762780613cc7f99132ba29f8e6ef950178e/pkgs/build-support/cc-wrapper/default.nix#L528-L533

Darwin’s `nix-support/libcxx-ldflags` already includes both `-stdlib=libc++` and `-lc++abi`. It can build and link C++ code fine when it is invoked as `clang++`, but it doesn’t include the C++ stuff when it is invoked as just `clang`. Unfortunately, unwrapped clang *does*, and some packages (such as Haskell and Bazel) expect to invoke `clang`  and have it do that when building and linking to C++ code.

For example, given (and pardon my C++98):

    #include <iostream>

    int main() {
        std::cout << "Hello, GitHub!" << std::endl;
    }

Compiling it with Xcode’s clang: `clang -o test test.cc -lc++` results in a working binary. Doing the same with the wrapped clang from nixpkgs results in:

    test.cc:1:10: fatal error: 'iostream' file not found
    #include <iostream>
             ^~~~~~~~~~
    1 error generated.

Which is because it’s ignoring the contents of `nix-support/libcxx-cxxflags`. If I specify the contents of that file on the command-line (or invoke it as `clang++`), it fails like this (and this is the kind of error affecting Haskell and Bazel):
```
Undefined symbols for architecture arm64:
  "std::terminate()", referenced from:
      ___clang_call_terminate in test-9e5058.o
  "___cxa_begin_catch", referenced from:
      std::__1::basic_ostream<char, std::__1::char_traits<char>>& std::__1::__put_character_sequence[abi:v160006]<char, std::__1::char_traits<char>>(std::__1::basic_ostream<char, std::__1::char_traits<char>>&, char const*, unsigned long) in test-9e5058.o
      ___clang_call_terminate in test-9e5058.o
  "___cxa_end_catch", referenced from:
      std::__1::basic_ostream<char, std::__1::char_traits<char>>& std::__1::__put_character_sequence[abi:v160006]<char, std::__1::char_traits<char>>(std::__1::basic_ostream<char, std::__1::char_traits<char>>&, char const*, unsigned long) in test-9e5058.o
  "___gxx_personality_v0", referenced from:
      std::__1::basic_ostream<char, std::__1::char_traits<char>>& std::__1::__put_character_sequence[abi:v160006]<char, std::__1::char_traits<char>>(std::__1::basic_ostream<char, std::__1::char_traits<char>>&, char const*, unsigned long) in test-9e5058.o
      std::__1::char_traits<char>::length(char const*) in test-9e5058.o
      std::__1::ostreambuf_iterator<char, std::__1::char_traits<char>> std::__1::__pad_and_output[abi:v160006]<char, std::__1::char_traits<char>>(std::__1::ostreambuf_iterator<char, std::__1::char_traits<char>>, char const*, char const*, char const*, std::__1::ios_base&, char) in test-9e5058.o
      std::__1::ostreambuf_iterator<char, std::__1::char_traits<char>>::ostreambuf_iterator[abi:v160006](std::__1::basic_ostream<char, std::__1::char_traits<char>>&) in test-9e5058.o
      std::__1::basic_ios<char, std::__1::char_traits<char>>::widen[abi:v160006](char) const in test-9e5058.o
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
If I add `-lc++abi`, it finally builds and links.
