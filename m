From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Mon, 18 Mar 2024 10:45:59 +0000
Message-ID: <290611.c2003570884@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-2003570884
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem can be reproduced on `x86_64-darwin` using the nix 23.11 version of clang and the following `bug.cpp` file (basically one of the lines from the skia source causing the build to fail):
```
#include <algorithm>
int bar;
int foo = std::min(SIZE_MAX / sizeof(bar), (size_t)INT_MAX);
```
Compiling it with `clang++ -c bug.cpp` on `x86_64-darwin` using the nix 23.11 version of clang causes a similar error as in the build logs of neovide:
```
bug.cpp:3:11: error: no matching function for call to 'min'
int foo = std::min(SIZE_MAX / sizeof(bar), (size_t)INT_MAX);
          ^~~~~~~~
/nix/store/zmdykn37lbbcg08hl57id820fdpaniqf-libcxx-16.0.6-dev/include/c++/v1/__algorithm/min.h:40:1: note: candidate template ignored: deduced conflicting types for parameter '_Tp' ('unsigned long long' vs. 'size_t' (aka 'unsigned long'))
min(const _Tp& __a, const _Tp& __b)
^
/nix/store/zmdykn37lbbcg08hl57id820fdpaniqf-libcxx-16.0.6-dev/include/c++/v1/__algorithm/min.h:51:1: note: candidate template ignored: could not match 'initializer_list<_Tp>' against 'unsigned long long'
min(initializer_list<_Tp> __t, _Compare __comp)
^
/nix/store/zmdykn37lbbcg08hl57id820fdpaniqf-libcxx-16.0.6-dev/include/c++/v1/__algorithm/min.h:60:1: note: candidate function template not viable: requires single argument '__t', but 2 arguments were provided
min(initializer_list<_Tp> __t)
^
/nix/store/zmdykn37lbbcg08hl57id820fdpaniqf-libcxx-16.0.6-dev/include/c++/v1/__algorithm/min.h:31:1: note: candidate function template not viable: requires 3 arguments, but 2 were provided
min(const _Tp& __a, const _Tp& __b, _Compare __comp)
^
1 error generated.
```
The compilation goes through fine when done on the same machine using Apple's clang or when done on `aarch64-darwin` using the nix 23.11 version of clang.

The problem seems to be that the nix version of `clang++` on `x86_64-darwin` defines `SIZE_MAX` as `unsigned long long`, while `sizeof(…)` still corresponds to `unsigned long`. Both the nix version of `clang++` on `aarch64-darwin` and Apple's `clang++` have `SIZE_MAX` (and `sizeof(…)`) defined as `unsigned long`. I'm not a C++ expert, but I somehow expected `SIZE_MAX` is simple the maximal value of the `size_t` type returned by `sizeof(…)`, so shouldn't they have the same type?
