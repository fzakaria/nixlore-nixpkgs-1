From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 17 Apr 2024 09:55:10 +0000
Message-ID: <304746.c2060869935@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2060869935
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nat@blahaj [~] $ nix shell nixpkgs#pkgsCross.riscv64.limine
error: builder for '/nix/store/4zryy3f1xv67xlzflar4dasa5cvasr82-limine-riscv64-unknown-linux-gnu-7.3.1.drv' failed with exit code 1;
       last 25 log lines:
       > checking for inttypes.h... yes
       > checking for stdint.h... yes
       > checking for strings.h... yes
       > checking for sys/stat.h... yes
       > checking for sys/types.h... yes
       > checking for unistd.h... yes
       > checking for stdint.h... (cached) yes
       > checking for stddef.h... yes
       > checking for stdbool.h... yes
       > checking for limits.h... yes
       > checking for inttypes.h... (cached) yes
       > checking for stdio.h... (cached) yes
       > checking for stdlib.h... (cached) yes
       > checking for string.h... (cached) yes
       > checking for clang (i686)... yes
       > checking for ld.lld (i686)... yes
       > checking for llvm-objcopy (i686)... no
       > checking for i686-elf-gcc (i686)... no
       > checking for riscv64-unknown-linux-gnu-gcc (i686)... yes
       > checking for riscv64-unknown-linux-gnu-ld (i686)... yes
       > checking for riscv64-unknown-linux-gnu-objcopy (i686)... yes
       > checking for riscv64-unknown-linux-gnu-objdump (i686)... yes
       > checking for riscv64-unknown-linux-gnu-readelf (i686)... yes
       > checking for gcc (i686)... no
       > error: could not find any valid toolchain for target 'i686'
       For full logs, run 'nix log /nix/store/4zryy3f1xv67xlzflar4dasa5cvasr82-limine-riscv64-unknown-linux-gnu-7.3.1.drv'.
```

yeah, so if `--enable-all` turns on ALL architectures according to the upstream then I don't think this is something desirable in nix.

~~the regular llvmPackages can target multiple triplets, while the one used in pkgsCross targets just one.~~

~~I guess the solution would be to build for just a single arch depending on target host~~
