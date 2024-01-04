From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Thu, 04 Jan 2024 14:13:51 +0000
Message-ID: <269548.c1877159615@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1877159615
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messed around with the link options a little.
```cmake
target_link_libraries(cxx_shared PRIVATE
      "-Wl,-unexported_symbols_list,${CMAKE_CURRENT_SOURCE_DIR}/../lib/libc++unexp.exp"
      "-Wl,-reexported_symbols_list,${CMAKE_CURRENT_SOURCE_DIR}/../lib/libc++abi.exp"
      "-Wl,-force_symbols_not_weak_list,${CMAKE_CURRENT_SOURCE_DIR}/../lib/notweak.exp"
      "-Wl,-force_symbols_weak_list,${CMAKE_CURRENT_SOURCE_DIR}/../lib/weak.exp")
```
and the only one needed to prevent the dlopen crashes is
`"-Wl,-force_symbols_not_weak_list,${CMAKE_CURRENT_SOURCE_DIR}/../lib/notweak.exp"` -- where `lib/notweak.exp` is:
```
# Remove the weak-def bit from these external symbols
__ZT*
__ZN*
__ZS*

```

though not sure how the symbols get marked weak in the first place. there is a macro `_LIBCPP_WEAK` that expands to `__attribute__((weak))` but removing does not resolve the segfaults and it is only marking [lib/new.cpp](https://github.com/llvm/llvm-project/blob/db34a94710bc93970b5a873b1eef5c7ae2a3e046/libcxx/src/new.cpp)
