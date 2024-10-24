From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: set up sandboxing
Date: Thu, 24 Oct 2024 12:53:59 +0000
Message-ID: <348406.c2435218187@nixpkgs.nixlore.dev>
In-Reply-To: <348406@nixpkgs.nixlore.dev>
References: <348406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348406#issuecomment-2435218187
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the patch on a aarch64-linux (rpi3) system.

glibc seems to use `fchownat` in their `chown` wrapper implementation.
```
Program terminated with signal SIGSYS, Bad system call.
#0  0x0000007faf143da0 in chown () from /nix/store/qii6jadf3xrhg4y0f5m09k11lh5ymwnv-glibc-2.40-36/lib/libc.so.6
(gdb) bt
#0  0x0000007faf143da0 in chown () from /nix/store/qii6jadf3xrhg4y0f5m09k11lh5ymwnv-glibc-2.40-36/lib/libc.so.6
#1  0x0000000000406da0 in main ()
(gdb) disassemble
Dump of assembler code for function chown:
   0x0000007faf143d80 <+0>:     mov     w4, w1
   0x0000007faf143d84 <+4>:     mov     w3, w2
   0x0000007faf143d88 <+8>:     mov     x1, x0
   0x0000007faf143d8c <+12>:    mov     w2, w4
   0x0000007faf143d90 <+16>:    mov     x0, #0xffffffffffffff9c         // #-100
   0x0000007faf143d94 <+20>:    mov     x4, #0x0                        // #0
   0x0000007faf143d98 <+24>:    mov     x8, #0x36                       // #54
   0x0000007faf143d9c <+28>:    svc     #0x0A
=> 0x0000007faf143da0 <+32>:    cmn     x0, #0x1, lsl #12
```
I also get the following line in my journal:
```
/etc/systemd/system/avahi-daemon.service:37: Failed to parse address family, ignoring: AF_UNSPEC
```
