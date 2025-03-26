From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Add arm-embedded-nano
Date: Wed, 26 Mar 2025 05:31:16 +0000
Message-ID: <392204.r2715945231@nixpkgs.nixlore.dev>
In-Reply-To: <392204@nixpkgs.nixlore.dev>
References: <392204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392204#pullrequestreview-2715945231
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.arm-embedded-nano.stdenv` builds fine on `aarch64-linux`. However, `pkgsCross.arm-embedded-nano.hello` fails:
```
hello> checking whether the C compiler works... no
hello> configure: error: in `/build/hello-2.12.1':
hello> configure: error: C compiler cannot create executables
hello> See `config.log' for more details
```

In `config.log`:
```
/nix/store/3v0cyab13cj668v1ywh2ywf9sxh82fzc-arm-none-eabi-binutils-2.43.1/bin/arm-none-eabi-ld: warning: -z relro ignored
/nix/store/3v0cyab13cj668v1ywh2ywf9sxh82fzc-arm-none-eabi-binutils-2.43.1/bin/arm-none-eabi-ld: /nix/store/hrxwq72pyk4pnyprgi4n9a94syh69wqw-newlib-arm-none-eabi-4.5.0.20241231
/arm-none-eabi/lib/libc.a(libc_a-exit.o): in function `exit':
/build/newlib-4.5.0.20241231/arm-none-eabi/newlib/../.././newlib/libc/stdlib/exit.c:65:(.text+0x3c): undefined reference to `_exit'
/nix/store/3v0cyab13cj668v1ywh2ywf9sxh82fzc-arm-none-eabi-binutils-2.43.1/bin/arm-none-eabi-ld: /nix/store/hrxwq72pyk4pnyprgi4n9a94syh69wqw-newlib-arm-none-eabi-4.5.0.20241231
/arm-none-eabi/lib/libc.a(libc_a-closer.o): in function `_close_r':
/build/newlib-4.5.0.20241231/arm-none-eabi/newlib/../.././newlib/libc/reent/closer.c:47:(.text+0x24): undefined reference to `_close'
/nix/store/3v0cyab13cj668v1ywh2ywf9sxh82fzc-arm-none-eabi-binutils-2.43.1/bin/arm-none-eabi-ld: /nix/store/hrxwq72pyk4pnyprgi4n9a94syh69wqw-newlib-arm-none-eabi-4.5.0.20241231
/arm-none-eabi/lib/libc.a(libc_a-lseekr.o): in function `_lseek_r':
/build/newlib-4.5.0.20241231/arm-none-eabi/newlib/../.././newlib/libc/reent/lseekr.c:49:(.text+0x30): undefined reference to `_lseek'
/nix/store/3v0cyab13cj668v1ywh2ywf9sxh82fzc-arm-none-eabi-binutils-2.43.1/bin/arm-none-eabi-ld: /nix/store/hrxwq72pyk4pnyprgi4n9a94syh69wqw-newlib-arm-none-eabi-4.5.0.20241231
/arm-none-eabi/lib/libc.a(libc_a-readr.o): in function `_read_r':
/build/newlib-4.5.0.20241231/arm-none-eabi/newlib/../.././newlib/libc/reent/readr.c:49:(.text+0x30): undefined reference to `_read'
/nix/store/3v0cyab13cj668v1ywh2ywf9sxh82fzc-arm-none-eabi-binutils-2.43.1/bin/arm-none-eabi-ld: /nix/store/hrxwq72pyk4pnyprgi4n9a94syh69wqw-newlib-arm-none-eabi-4.5.0.20241231
/arm-none-eabi/lib/libc.a(libc_a-writer.o): in function `_write_r':
/build/newlib-4.5.0.20241231/arm-none-eabi/newlib/../.././newlib/libc/reent/writer.c:49:(.text+0x30): undefined reference to `_write'
/nix/store/3v0cyab13cj668v1ywh2ywf9sxh82fzc-arm-none-eabi-binutils-2.43.1/bin/arm-none-eabi-ld: /nix/store/hrxwq72pyk4pnyprgi4n9a94syh69wqw-newlib-arm-none-eabi-4.5.0.20241231
/arm-none-eabi/lib/libc.a(libc_a-sbrkr.o): in function `_sbrk_r':
/build/newlib-4.5.0.20241231/arm-none-eabi/newlib/../.././newlib/libc/reent/sbrkr.c:51:(.text+0x24): undefined reference to `_sbrk'
collect2: error: ld returned 1 exit status
```
