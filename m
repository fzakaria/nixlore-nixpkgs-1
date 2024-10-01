From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Tue, 01 Oct 2024 11:42:39 +0000
Message-ID: <344665.c2385555329@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2385555329
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Want to fix it then?

Yes, will open a different PR for this given that it's not a requirement for this one.

The build goes further now:

```
# LD      arch/x86/boot/setup.elf
  /nix/store/zb769plpdp2cj3yj43zp666qsyqyw4r2-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/bin/x86_64-unknown-linux-gnu-ld -m elf_x86_64 -z noexecstack  -m e
lf_i386 -z noexecstack -T ../arch/x86/boot/setup.ld arch/x86/boot/a20.o arch/x86/boot/bioscall.o arch/x86/boot/cmdline.o arch/x86/boot/copy.o arch/x86/boot/cp
u.o arch/x86/boot/cpuflags.o arch/x86/boot/cpucheck.o arch/x86/boot/early_serial_console.o arch/x86/boot/edd.o arch/x86/boot/header.o arch/x86/boot/main.o arc
h/x86/boot/memory.o arch/x86/boot/pm.o arch/x86/boot/pmjump.o arch/x86/boot/printf.o arch/x86/boot/regs.o arch/x86/boot/string.o arch/x86/boot/tty.o arch/x86/
boot/video.o arch/x86/boot/video-mode.o arch/x86/boot/version.o arch/x86/boot/video-vga.o arch/x86/boot/video-vesa.o arch/x86/boot/video-bios.o -o arch/x86/bo
ot/setup.elf
x86_64-unknown-linux-gnu-ld: error: ../arch/x86/boot/setup.ld:15: unable to move location counter (0x204) backward to 0x1ef for section '.bstext'
make[2]: *** [../arch/x86/boot/Makefile:93: arch/x86/boot/setup.elf] Error 1
make[1]: *** [../arch/x86/Makefile:302: bzImage] Error 2
make[1]: *** Waiting for unfinished jobs....

```

We're getting closer.
