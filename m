From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt-nolibc
Date: Wed, 06 Aug 2025 09:45:20 +0000
Message-ID: <380604.c3158777576@nixpkgs.nixlore.dev>
In-Reply-To: <380604@nixpkgs.nixlore.dev>
References: <380604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380604#issuecomment-3158777576
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `compiler-rt` has always required Bionic libc on Android:

https://github.com/llvm/llvm-project/blame/04691aae0dd783162919c85aef5b8b143c0ca411/compiler-rt/lib/builtins/os_version_check.c#L313

---

Could someone explain what's happening here? Why is the compiler of `compiler-rt` getting `compiler-rt-no-libc`?  Was it always this way? In my mind, it `compiler-rt` shouldn't need a runtime to link to.

Why is `compiler-rt` using `clangWithLibcAndBasicRt` in `llvm/common/default.nix`?

Why not use `stdenvNoLibc` here? (Edit: seems that compiler-rt requires libc... https://github.com/llvm/llvm-project/issues/127227)

https://github.com/NixOS/nixpkgs/blob/e2000273f2bb4ea10724aad6f2c1d27f0a1669a2/pkgs/development/compilers/llvm/common/default.nix#L507-L517

---

```
nix-repl> buildPackages.llvmPackages.clang.passthru.nixSupport.cc-cflags
[
  "-rtlib=compiler-rt"
  "-Wno-unused-command-line-argument"
  "-B/nix/store/r9bdakv45qd6hgi64pkgx4aw64m3wn4x-compiler-rt-libc-aarch64-unknown-linux-android-19.1.7/lib"
  "--unwindlib=libunwind"
  "-lunwind"
]

nix-repl> llvmPackages.compiler-rt.outPath
"/nix/store/r9bdakv45qd6hgi64pkgx4aw64m3wn4x-compiler-rt-libc-aarch64-unknown-linux-android-19.1.7"

nix-repl> llvmPackages.compiler-rt.stdenv.cc.passthru.nixSupport.cc-cflags
[
  "-rtlib=compiler-rt"
  "-Wno-unused-command-line-argument"
  "-B/nix/store/hyvhs0yl050n2s8hlwclazcbqsay904s-compiler-rt-aarch64-unknown-linux-android-19.1.7/lib"
  "--unwindlib=libunwind"
  "-lunwind"
]

nix-repl> llvmPackages.compiler-rt-no-libc.outPath
"/nix/store/hyvhs0yl050n2s8hlwclazcbqsay904s-compiler-rt-aarch64-unknown-linux-android-19.1.7"
```
