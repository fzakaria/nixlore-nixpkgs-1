From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Sat, 26 Apr 2025 10:55:40 +0000
Message-ID: <398741.rc2061260201@nixpkgs.nixlore.dev>
In-Reply-To: <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev> <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#discussion_r2061260201
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
> @@ -0,0 +1,35 @@
> [...]
> +nix-build -A pkgsLLVM.hello
> +```
> +
> +This will compile the GNU hello package with LLVM and the lld linker like previously mentioned.
> +
> +#### Using `clangStdenv` {#sec-building-packages-with-llvm-using-clang-stdenv}
> +
> +Another simple way is to override the stdenv with `clangStdenv`. This causes a single package to be built with Clang. However, this `stdenv` does not provide compiler-rt, libc++, and libunwind. It will use the platform's default. This is the preferred way to make something use Clang in nixpkgs when packaging a piece of software. There are cases where providing just Clang isn't enough, this is where the `libcxxStdenv` comes in. `libcxxStdenv` uses Clang with libc++ and compiler-rt.

Some awkward phrasing here. How about this?

```suggestion
Another simple way is to override the stdenv with `clangStdenv`. This causes a single package to be built with Clang. However, this `stdenv` does not override platform defaults to use compiler-rt, libc++, and libunwind. This is the preferred way to make a single package in nixpkgs build with Clang. There are cases where just Clang isn't enough. For these situations, there is `libcxxStdenv`, which uses Clang with libc++ and compiler-rt.
```
