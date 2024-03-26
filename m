From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Tue, 26 Mar 2024 08:04:50 +0000
Message-ID: <298048.rc1538742528@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1538170906@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1538170906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1538742528
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    platforms = [
> +      "i686-linux"
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +      "riscv-linux"
> +    ];

I'm not exactly sure what to put here. I think, by building Limine with clang, this project (cross)compiles on every architecture properly. However, the resulting files (used to create bootable images) may not run on all platforms.

@48cf @mintsuki what can you say about the platform support of Limine?

From the [README](https://github.com/limine-bootloader/limine?tab=readme-ov-file#supported-architectures)

> - IA-32 (32-bit x86)
> - x86-64
> - aarch64 (arm64)
> - riscv64

For reference: `lib.platforms.all` refers to
```nix
[ "i686-cygwin" "x86_64-cygwin" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" "i686-freebsd13" "x86_64-freebsd13" "aarch64-genode" "i686-genode" "x86_64-genode" "x86_64-solaris" "javascript-ghcjs" "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" "mmix-mmixware" "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" "aarch64_be-none" "aarch64-none" "arm-none" "armv6l-none" "avr-none" "i686-none" "microblaze-none" "microblazeel-none" "mips-none" "mips64-none" "msp430-none" "or1k-none" "m68k-none" "powerpc-none" "powerpcle-none" "riscv32-none" "riscv64-none" "rx-none" "s390-none" "s390x-none" "vc4-none" "x86_64-none" "i686-openbsd" "x86_64-openbsd" "x86_64-redox" "wasm64-wasi" "wasm32-wasi" "x86_64-windows" "i686-windows" ]
```
