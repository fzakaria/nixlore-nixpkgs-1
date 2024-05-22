From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dovecot2 can't run with various memory allocators that aren't libc
Date: Wed, 22 May 2024 16:29:11 +0000
Message-ID: <313721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313721
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

dovecot2 can't run with various memory allocators that aren't libc

### Steps To Reproduce
Steps to reproduce the behavior:
use dovecot2 along with scudo or some of the allocators below

```
environment.memoryAllocator.provider = "scudo";  or = "graphene-hardened"; or "graphene-hardened-light"
```

using the scudo allocator scheme like provided by the nixpkgs hardened nixos profile/module results in error messages such as

```
May 22 10:40:48 dovecot[817]: auth: Error: Scudo ERROR: allocator is out of memory trying to allocate 0xd8 bytes
May 22 10:40:48 dovecot[817]: auth: Fatal: master: service(auth): child 973 returned error 1
May 22 10:40:48 dovecot[814]: master: Error: service(auth): command startup failed, throttling for 60.000 secs
```
Trying out "graphene-hardened" with or without applying the whole nixos hardened profile gives me the same issue.
upon closer inspection using coredumpctl I get

```
       Message: Process 812 (log) of user 0 dumped core.

                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libdovecot.so.0 without build-id.
                Module log without build-id.
                Stack trace of thread 812:
                #0  0x00007ff02c16fefc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                #1  0x00007ff02c11fe86 raise (libc.so.6 + 0x3fe86)
                #2  0x00007ff02c108935 abort (libc.so.6 + 0x28935)
                #3  0x00007ff02c4a70e9 fatal_error (libhardened_malloc.so + 0x20e9)
                #4  0x00007ff02c4a7412 init_slow_path (libhardened_malloc.so + 0x2412)
                #5  0x00007ff02c4a784f malloc.cold (libhardened_malloc.so + 0x284f)
                #6  0x00007ff02bf36b0e _GLOBAL__sub_I_eh_alloc.cc (libstdc++.so.6 + 0xb8b0e)
                #7  0x00007ff02c4bb08e call_init (ld-linux-x86-64.so.2 + 0x508e)
                #8  0x00007ff02c4bb17c _dl_init (ld-linux-x86-64.so.2 + 0x517c)
                #9  0x00007ff02c4d1c30 _dl_start_user (ld-linux-x86-64.so.2 + 0x1bc30)
                ELF object binary architecture: AMD x86-64
```

or for the graphene-hardened-light one

```
               Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libdovecot.so.0 without build-id.
                Module log without build-id.
                Stack trace of thread 811:
                #0  0x00007fce8a6b6efc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                #1  0x00007fce8a666e86 raise (libc.so.6 + 0x3fe86)
                #2  0x00007fce8a64f935 abort (libc.so.6 + 0x28935)
                #3  0x00007fce8a9ee0e9 fatal_error (libhardened_malloc-light.so + 0x20e9)
                #4  0x00007fce8a9ee404 init_slow_path (libhardened_malloc-light.so + 0x2404)
                #5  0x00007fce8a9ee825 malloc.cold (libhardened_malloc-light.so + 0x2825)
                #6  0x00007fce8a47db0e _GLOBAL__sub_I_eh_alloc.cc (libstdc++.so.6 + 0xb8b0e)
                #7  0x00007fce8aa0208e call_init (ld-linux-x86-64.so.2 + 0x508e)
                #8  0x00007fce8aa0217c _dl_init (ld-linux-x86-64.so.2 + 0x517c)
                #9  0x00007fce8aa18c30 _dl_start_user (ld-linux-x86-64.so.2 + 0x1bc30)
                ELF object binary architecture: AMD x86-64
```

currently using  nixpkgs @

https://github.com/NixOS/nixpkgs/pull/313467/commits/bbe77ffdfaedc10a95d0b1bc704d20cefdf7a5fc

but the issue is also existent on unstable - 23.11

Also it happens regardless of the amount of memory present on the system as it seems

### Expected behavior
Maybe it would make sense to notify the user that these allocators can't be used along with dovecot2 



### Notify maintainers

@fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313721
