From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Fri, 12 Apr 2024 06:38:34 +0000
Message-ID: <302489.c2051087316@nixpkgs.nixlore.dev>
In-Reply-To: <302489@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#issuecomment-2051087316
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `llvmPackages_git.llvm` is OK on x86_64-darwin, but `llvmPackages_git.compiler-rt` fails with

```
[565/699] Linking CXX shared library lib/darwin/libclang_rt.stats_osx_dynamic.dylib
FAILED: lib/darwin/libclang_rt.stats_osx_dynamic.dylib
...
clang-16: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
clang-16: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/8vh6l74rmw7m1i26yndc4g2mpfnz95iq-libcxx-16.0.6/lib/libc++.dylib
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/8vh6l74rmw7m1i26yndc4g2mpfnz95iq-libcxx-16.0.6/lib/libc++abi.dylib
Undefined symbols for architecture x86_64:
  "__os_trace_encode", referenced from:
      __sanitizer::LogFullErrorReport(char const*) in sanitizer_mac.cpp.o
  "__os_trace_internal", referenced from:
      __sanitizer::LogFullErrorReport(char const*) in sanitizer_mac.cpp.o
ld: symbol(s) not found for architecture x86_64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```

Looks like reverting https://github.com/llvm/llvm-project/commit/19268ac55106834701b1c41acded4d413a3502e9 fixes the issue.
