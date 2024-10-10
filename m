From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: 13.5.7 -> 14.0
Date: Thu, 10 Oct 2024 09:10:08 +0000
Message-ID: <347698.c2404537484@nixpkgs.nixlore.dev>
In-Reply-To: <347698@nixpkgs.nixlore.dev>
References: <347698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347698#issuecomment-2404537484
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently get a segfault when trying to run the browsers.
Since I'm not really experienced in debugging segfaults, I'm sharing my findings so far and hopefully someone can help:

In `journalctl` I see:
```console
Oct 10 11:03:44 home-pc systemd-coredump[68167]: [🡕] Process 64009 (firefox) of user 1000 dumped core.
                                                 
                                                 Module libgcc_s.so.1 without build-id.
                                                 Module libstdc++.so.6 without build-id.
                                                 Stack trace of thread 64009:
                                                 #0  0x00000000001b41c0 n/a (n/a + 0x0)
                                                 ELF object binary architecture: AMD x86-64
Oct 10 11:03:44 home-pc systemd[1]: systemd-coredump@0-68166-0.service: Deactivated successfully.
```

and `coredumpctl debug` gives me the following backtrace:
```console
(gdb) bt
#0  0x00000000001b41c0 in ?? ()
#1  0x00007efd08f7726e in call_init () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#2  0x00007efd08f7736c in _dl_init () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#3  0x00007efd08f73586 in _dl_catch_exception () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#4  0x00007efd08f7dffe in dl_open_worker () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#5  0x00007efd08f734f1 in _dl_catch_exception () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#6  0x00007efd08f7e38c in _dl_open () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#7  0x00007efd08a704dc in dlopen_doit () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6
#8  0x00007efd08f734f1 in _dl_catch_exception () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#9  0x00007efd08f73623 in _dl_catch_error () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#10 0x00007efd08a6ff57 in _dlerror_run () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6
#11 0x00007efd08a705b1 in dlopen@GLIBC_2.2.5 () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6
#12 0x0000559a96dca1f2 in ?? ()
#13 0x0000559a96dc90a1 in ?? ()
#14 0x0000559a96dc8c8b in ?? ()
#15 0x00007efd08a0e14e in __libc_start_call_main () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6
#16 0x00007efd08a0e209 in __libc_start_main_impl () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6
#17 0x0000559a96dc8a0a in _start ()
```

Some context: I'm running stable NixOS 24.05 with GNOME on Wayland.
