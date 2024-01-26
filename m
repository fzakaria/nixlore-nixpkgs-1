From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Fri, 26 Jan 2024 20:13:59 +0000
Message-ID: <267540.c1912633458@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1912633458
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(23.05 does not work. 22.11 does.)
I have tweaked my config overriding X from 22.11 into bumblebee from 23.11. X starts now, but any process using GLX crashes with "stack smashing detected", example backtrace:
```
                #0  0x00007f2c6d026d7c __pthread_kill_implementation (libc.so.6 + 0x8cd7c)
                #1  0x00007f2c6cfd79c6 raise (libc.so.6 + 0x3d9c6)
                #2  0x00007f2c6cfc08fa abort (libc.so.6 + 0x268fa)
                #3  0x00007f2c6cfc1767 __libc_message.cold (libc.so.6 + 0x27767)
                #4  0x00007f2c6d0b57f9 __fortify_fail (libc.so.6 + 0x11b7f9)
                #5  0x00007f2c6d0b6aa4 __stack_chk_fail (libc.so.6 + 0x11caa4)
                #6  0x00007f2c6d020df5 _dlerror_run (libc.so.6 + 0x86df5)
                #7  0x00007f2c6d021271 dlopen@GLIBC_2.2.5 (libc.so.6 + 0x87271)
                #8  0x00007f2c6d5c2764 dlopen (libdlfaker.so + 0x1764)
                #9  0x00007f2c6ce6fc9a __glXLookupVendorByName (libGLX.so.0 + 0x8c9a)
                #10 0x00007f2c6ce712a5 __glXLookupVendorByScreen (libGLX.so.0 + 0xa2a5)
                #11 0x00007f2c6ce6a9f8 glXChooseFBConfig (libGLX.so.0 + 0x39f8)
                #12 0x00007f2c6d53be87 _ZN9glxvisual14chooseFBConfigEP9_XDisplayiPKiRi (libvglfaker.so + 0x90e87)
                #13 0x00007f2c6d53c988 _ZN9glxvisual21configsFromVisAttribsEP9_XDisplayiPKiRib (libvglfaker.so + 0x91988)
                #14 0x00007f2c6d5096d2 glXChooseVisual (libvglfaker.so + 0x5e6d2)
                #15 0x0000000000402432 main (glxinfo + 0x2432)
                #16 0x00007f2c6cfc1fce __libc_start_call_main (libc.so.6 + 0x27fce)
                #17 0x00007f2c6cfc2089 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28089)
                #18 0x0000000000402fa5 _start (glxinfo + 0x2fa5)
```
runtime glx again ... :face_with_spiral_eyes:
maybe the path investigating GCC compatibility issues is the right one
