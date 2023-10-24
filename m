From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Tue, 24 Oct 2023 09:55:05 +0000
Message-ID: <262080.c1776892207@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1776892207
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the crash. I get the following `LD_LIBRARY_PATH`:

```
/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32:/nix/store/jv2zvh0h6ippks9ib0ii6gwxmnypfi5r-pipewire-0.3.71-jack/lib
```

If I remove `/usr/lib`, the crash disappears.

The crashdump I get says this:

```
                #0  0x00007f9878dfdadc __pthread_kill_implementation (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 + 0x87adc)
                #1  0x00007f9878daecb6 raise (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 + 0x38cb6)
                #2  0x00007f9878d988ba abort (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 + 0x228ba)
                #3  0x00007f9878d995f5 __libc_message.cold (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 + 0x235f5)
                #4  0x00007f9878e8d629 __fortify_fail (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 + 0x117629)
                #5  0x00007f9878e8d604 __stack_chk_fail (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 + 0x117604)
                #6  0x00007f9878df86c1 __lll_elision_init (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 + 0x826c1)
                #7  0x00007f987915bfa3 dl_main (ld-linux-x86-64.so.2 + 0x1dfa3)
                #8  0x00007f9879158703 _dl_sysdep_start (ld-linux-x86-64.so.2 + 0x1a703)
                #9  0x00007f9879159e1e _dl_start (ld-linux-x86-64.so.2 + 0x1be1e)
                #10 0x00007f9879158cd8 _start (ld-linux-x86-64.so.2 + 0x1acd8)
```
