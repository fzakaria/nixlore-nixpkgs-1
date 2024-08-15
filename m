From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Thu, 15 Aug 2024 21:26:17 +0000
Message-ID: <330048.rc1719018912@nixpkgs.nixlore.dev>
In-Reply-To: <330048.rc1703098477@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev> <330048.rc1703098477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#discussion_r1719018912
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -417,7 +425,9 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>  
>    enableParallelBuilding = true;
>  
> -  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" ];
> +  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" ]
> +    # Clang does not support zerocallusedregs on arm

Got this
```
# CC32    arch/arm64/kernel/vdso32/note.o
  /nix/store/hln7mn61cjzsnqwy0p392kgsiq3k5c2v-aarch64-unknown-linux-gnu-clang-wrapper-18.1.8/bin/aarch64-unknown-linux-gnu-cc --target=arm-linux-gnueabi -Wp,-MD,arch/arm64/kernel/vdso32/.note.o.d -DBUILD_VDSO -D__KERNEL__ -nostdinc -isystem /nix/store/hln7mn61cjzsnqwy0p392kgsiq3k5c2v-aarch64-unknown-linux-gnu-clang-wrapper-18.1.8/resource-root/include -I./arch/arm64/include -I./arch/arm64/include/generated  -I./include -I./arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I./include/uapi -I./include/generated/uapi -include ./include/linux/compiler-version.h -include ./include/linux/kconfig.h -g -mabi=aapcs-linux -mfloat-abi=soft -mlittle-endian -fPIC -fno-builtin -fno-stack-protector -DDISABLE_BRANCH_PROFILING -march=armv8-a -DENABLE_COMPAT_VDSO=1 -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -Werror-implicit-function-declaration -Wno-format-security -std=gnu11 -O2 -fno-strict-overflow -Werror=date-time -D__uint128_t='void*' -Wno-int-to-pointer-cast -mthumb -fomit-frame-pointer -c -o arch/arm64/kernel/vdso32/note.o arch/arm64/kernel/vdso32/note.c
```
