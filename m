From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Thu, 17 Apr 2025 16:04:14 +0000
Message-ID: <398741.rc2049260020@nixpkgs.nixlore.dev>
In-Reply-To: <398741.rc2048586463@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev> <398741.rc2048586463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#discussion_r2049260020
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
> @@ -0,0 +1,31 @@
> [...]
> +
> +Note that we set `linker` to `lld`, this is because LLVM has its own linker called "lld". By setting it, we utilize Clang and lld within this new instance of nixpkgs. There is a shorthand method which nixpkgs supports for building everything with LLVM is via `pkgsLLVM`. This is easier to be used with `nix-build` (or `nix build`). An example of this is as simple as the following:
> +
> +```bash
> +nix-build -A pkgsLLVM.hello
> +```
> +
> +This will compile the GNU hello package with LLVM and the lld linker like previously mentioned. Another simple way is to override the stdenv with `clangStdenv`. This causes a single package to be built with Clang. However, this `stdenv` does not provide compiler-rt, libc++, and libunwind. It will use the platform's default. This is the preferred way to make something use Clang in nixpkgs when packaging a piece of software. There are cases where providing just Clang isn't enough, this is where the `libcxxStdenv` comes in. `libcxxStdenv` uses Clang with libc++ and compiler-rt.

It has been split off into it's own heading now.
