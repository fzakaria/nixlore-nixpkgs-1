From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-vscode-cpptools: 1.20.5 -> 1.21.4
Date: Fri, 26 Jul 2024 14:45:13 +0000
Message-ID: <330165.c2252923852@nixpkgs.nixlore.dev>
In-Reply-To: <330165@nixpkgs.nixlore.dev>
References: <330165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330165#issuecomment-2252923852
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All three of those executables are segfaulting me on x86-64_linux:
```
[nix-shell:~/.cache/nixpkgs-review/pr-330165]$ ./results/vscode-extensions.ms-vscode.cpptools/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-wordexp 
Segmentation fault (core dumped)

[nix-shell:~/.cache/nixpkgs-review/pr-330165]$ gdb ./results/vscode-extensions.ms-vscode.cpptools/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv 
GNU gdb (GDB) 14.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from ./results/vscode-extensions.ms-vscode.cpptools/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv...
(gdb) r
Starting program: /nix/store/ls9b3p24fq9mwmmk37372dwf5kis75zg-vscode-extension-ms-vscode-cpptools-1.21.4/share/vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv 
Downloading separate debug info for system-supplied DSO at 0x7ffff7fc5000
warning: Unable to find libthread_db matching inferior's thread library, thread debugging will not be available.                                                

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7f6dcec in do_init_fini ()
   from /nix/store/ls9b3p24fq9mwmmk37372dwf5kis75zg-vscode-extension-ms-vscode-cpptools-1.21.4/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so
(gdb) bt
#0  0x00007ffff7f6dcec in do_init_fini ()
   from /nix/store/ls9b3p24fq9mwmmk37372dwf5kis75zg-vscode-extension-ms-vscode-cpptools-1.21.4/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so
#1  0x00007ffff7f6fc54 in __libc_start_init ()
   from /nix/store/ls9b3p24fq9mwmmk37372dwf5kis75zg-vscode-extension-ms-vscode-cpptools-1.21.4/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so
#2  0x00007ffff7f31d4a in libc_start_main_stage2 ()
   from /nix/store/ls9b3p24fq9mwmmk37372dwf5kis75zg-vscode-extension-ms-vscode-cpptools-1.21.4/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so
#3  0x0000000000642b04 in _start ()
```
