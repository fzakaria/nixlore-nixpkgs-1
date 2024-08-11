From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser crashes when using bridges
Date: Sun, 11 Aug 2024 17:51:10 +0000
Message-ID: <331851.c2282838108@nixpkgs.nixlore.dev>
In-Reply-To: <331851@nixpkgs.nixlore.dev>
References: <331851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331851#issuecomment-2282838108
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check if it's still an issue with 13.5.2? I at least can't reproduce it on that version.

Oh, I was testing on 24.05. On `nixos-unstable` I can reproduce the issue.

I'm not really familiar with debugging segfaults, here is `valgrind`'s output:

```console
❯ valgrind result/share/tor-browser/TorBrowser/Tor/PluggableTransports/lyrebird
==275863== Memcheck, a memory error detector
==275863== Copyright (C) 2002-2022, and GNU GPL'd, by Julian Seward et al.
==275863== Using Valgrind-3.22.0 and LibVEX; rerun with -h for copyright info
==275863== Command: result/share/tor-browser/TorBrowser/Tor/PluggableTransports/lyrebird
==275863==
==275863==
==275863== Process terminating with default action of signal 11 (SIGSEGV): dumping core
==275863==  Bad permissions for mapped region at address 0x4002E0
==275863==    at 0x401F8E8: dl_main (in /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/ld-linux-x86-64.so.2)
==275863==    by 0x401C4A2: _dl_sysdep_start (in /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/ld-linux-x86-64.so.2)
==275863==    by 0x401DD1D: _dl_start (in /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/ld-linux-x86-64.so.2)
==275863==    by 0x401CAB7: ??? (in /nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/ld-linux-x86-64.so.2)
==275863==
==275863== HEAP SUMMARY:
==275863==     in use at exit: 0 bytes in 0 blocks
==275863==   total heap usage: 0 allocs, 0 frees, 0 bytes allocated
==275863==
==275863== All heap blocks were freed -- no leaks are possible
==275863==
==275863== For lists of detected and suppressed errors, rerun with: -s
==275863== ERROR SUMMARY: 0 errors from 0 contexts (suppressed: 0 from 0)
zsh: segmentation fault (core dumped)  valgrind result/share/tor-browser/TorBrowser/Tor/PluggableTransports/lyrebird
```
