From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 11 Sep 2024 23:36:14 +0000
Message-ID: <304746.c2344972850@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2344972850
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lmfao, using `llvmPackages.stdenv` for both host tool and bootloader fails because of #277564 - there are GNU binutils in `llvmPackages.stdenv` instead of LLVM tools. Limine needs Clang+LLVM toolchain or GCC+GNU toolchain, it can't be mixed

```
limine-aarch64-unknown-linux-gnu> checking for clang (aarch64)... yes
limine-aarch64-unknown-linux-gnu> checking for ld.lld (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-unknown-none-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-elf-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-none-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-none-elf-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-unknown-none-elf-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-linux-gnu-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-pc-linux-gnu-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-unknown-linux-gnu-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for aarch64-unknown-linux-gnu-gcc (aarch64)... no
limine-aarch64-unknown-linux-gnu> checking for gcc (aarch64)... no
```

finds clang, fails on ld.lld because llvmPackages.stdenv gives us GNU toolchain and starts looking for gcc which ofc doesn't exist.

I'll force-push my PR with allVariants toggle

EDIT: actually it works now when using pkgsCross, but not when doing a regular build, wtf

```
limine> checking for llvm-objcopy (i686)... yes
limine> checking for llvm-objdump (i686)... yes
limine> checking for llvm-readelf (i686)... yes
limine> checking for clang (i686)... yes
limine> checking for ld.lld (i686)... yes
limine> checking for llvm-objcopy (i686)... yes
limine> checking for llvm-objdump (i686)... yes
limine> checking for clang (x86_64)... yes
limine> checking for ld.lld (x86_64)... yes
limine> checking for llvm-objcopy (x86_64)... yes
limine> checking for llvm-objdump (x86_64)... yes
limine> checking for clang (aarch64)... yes
limine> checking for ld.lld (aarch64)... yes
limine> checking for llvm-objcopy (aarch64)... yes
limine> checking for llvm-objdump (aarch64)... yes
limine> checking for clang (riscv64)... yes
limine> checking for ld.lld (riscv64)... yes
limine> checking for llvm-objcopy (riscv64)... yes
limine> checking for llvm-objdump (riscv64)... yes
limine> checking for riscv64-unknown-none-gcc (riscv64)... no
limine> checking for riscv64-elf-gcc (riscv64)... no
limine> checking for riscv64-none-gcc (riscv64)... no
limine> checking for riscv64-none-elf-gcc (riscv64)... no
limine> checking for riscv64-unknown-none-elf-gcc (riscv64)... no
limine> checking for riscv64-linux-gnu-gcc (riscv64)... no
limine> checking for riscv64-pc-linux-gnu-gcc (riscv64)... no
limine> checking for riscv64-unknown-linux-gnu-gcc (riscv64)... no
limine> checking for x86_64-unknown-linux-gnu-gcc (riscv64)... no
limine> checking for gcc (riscv64)... no
```

why tf is it suddenly looking for gcc if apparently it found everything from llvm for riscv64
