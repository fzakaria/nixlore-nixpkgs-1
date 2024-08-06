From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's udevadm fails in extra-utils
Date: Tue, 06 Aug 2024 01:59:39 +0000
Message-ID: <331907.c2270220153@nixpkgs.nixlore.dev>
In-Reply-To: <331907@nixpkgs.nixlore.dev>
References: <331907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331907#issuecomment-2270220153
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a disassembly of the program https://termbin.com/g0um

Tried using gdb.
```
Reading symbols from /nix/store/cb9140939brgj80d7dxgzyx7pi49my34-extra-utils/bin/udevadm...
(No debugging symbols found in /nix/store/cb9140939brgj80d7dxgzyx7pi49my34-extra-utils/bin/udevadm)
(gdb) run
Starting program: /nix/store/cb9140939brgj80d7dxgzyx7pi49my34-extra-utils/bin/udevadm
During startup program terminated with signal SIGSEGV, Segmentation fault.
(gdb) info registers
The program has no registers now.
(gdb) disassemble
No frame selected.
(gdb) disassemble main
No symbol table is loaded.  Use the "file" command.
(gdb) disassemble __libc_start_main
Dump of assembler code for function __libc_start_main@plt:
   0x0000000000078a90 <+0>:	adrp	x16, 0xa9000
   0x0000000000078a94 <+4>:	ldr	x17, [x16, #2424]
   0x0000000000078a98 <+8>:	add	x16, x16, #0x978
   0x0000000000078a9c <+12>:	br	x17
End of assembler dump.
(gdb) disassemble 
```
Seems something did change which caused this segfualt: https://termbin.com/5612
