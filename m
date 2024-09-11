From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 11 Sep 2024 23:51:29 +0000
Message-ID: <304746.c2344987750@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2344987750
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to enforce LLVM only with `env.TOOLCHAIN_FOR_TARGET = "llvm";` which does this instead which is weird because everything was found according to logs above the error...

```
checking for clang (i686)... yes
checking for ld.lld (i686)... yes
checking for llvm-objcopy (i686)... yes
checking for llvm-objdump (i686)... yes
checking for llvm-readelf (i686)... yes
checking for clang (i686)... yes
checking for ld.lld (i686)... yes
checking for llvm-objcopy (i686)... yes
checking for llvm-objdump (i686)... yes
checking for clang (x86_64)... yes
checking for ld.lld (x86_64)... yes
checking for llvm-objcopy (x86_64)... yes
checking for llvm-objdump (x86_64)... yes
checking for clang (aarch64)... yes
checking for ld.lld (aarch64)... yes
checking for llvm-objcopy (aarch64)... yes
checking for llvm-objdump (aarch64)... yes
checking for clang (riscv64)... yes
checking for ld.lld (riscv64)... yes
checking for llvm-objcopy (riscv64)... yes
checking for llvm-objdump (riscv64)... yes
error: could not detect LLVM toolchain
```

edit: ok, that's because of https://github.com/NixOS/nixpkgs/pull/338953/files#diff-ee3b65a4d50b12abb30b132b9ccc8660d5540301bc0a8d6f32fe0fed15926d34R43-R47
