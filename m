From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] extempore: init v0.8.9
Date: Wed, 15 Jan 2025 17:12:57 +0000
Message-ID: <373998.rc1917048237@nixpkgs.nixlore.dev>
In-Reply-To: <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev> <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998#discussion_r1917048237
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/extempore/default.nix b/pkgs/development/compilers/extempore/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +  python3,
> +  libffi,
> +  xorg,
> +  mesa, # Mesa for OpenGL support
> +  libGL, # Added explicit libGL dependency
> +}:
> +let
> +  llvm-patch = writeText "llvm-3.8.0-extempore.patch" ''

I tried to build extempore and failed:

```
building '/nix/store/7jnc2xbl1pxygvjknhaarcgc3qpizcqx-llvm-3.8.0.drv'...
llvm> Running phase: unpackPhase
llvm> unpacking source archive /nix/store/k8mxmwg2967ba7b0lksc1kh29y8wbnlz-llvm-3.8.0.src.tar.xz
llvm> source root is llvm-3.8.0.src
llvm> setting SOURCE_DATE_EPOCH to timestamp 1456961883 of file llvm-3.8.0.src/docs/ReleaseNotes.rstllvm> Running phase: patchPhase
llvm> applying patch /nix/store/7zbw2hlsppmjkjazz4d16n3wjgcxfqgc-llvm-3.8.0-extempore.patch
llvm> patching file lib/AsmParser/LLParser.cpp
llvm> patching file lib/ExecutionEngine/MCJIT/MCJIT.cpp
llvm> patching file include/llvm/IR/ValueMap.h
llvm> Hunk #1 FAILED at 99.
llvm> 1 out of 1 hunk FAILED -- saving rejects to file include/llvm/IR/ValueMap.h.rej
```
