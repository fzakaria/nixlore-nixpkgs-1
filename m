From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password segfaults on startup
Date: Sun, 29 Oct 2023 23:22:58 +0000
Message-ID: <263863.c1784264920@nixpkgs.nixlore.dev>
In-Reply-To: <263863@nixpkgs.nixlore.dev>
References: <263863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263863#issuecomment-1784264920
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to launch GDB and capture the segfault, too bad there are zero debug symbols left for me to understand what exactly is going on:
```
Thread 1 "1password" received signal SIGSEGV, Segmentation fault.
0x000055555c3ae36a in ?? ()
(gdb) bt
#0  0x000055555c3ae36a in ?? ()
#1  0x0000000000000001 in ?? ()
#2  0x0000000100000005 in ?? ()
#3  0x0000295001d96920 in ?? ()
#4  0x0000295001d96928 in ?? ()
#5  0x0000295001d96928 in ?? ()
#6  0x0000000000000000 in ?? ()
(gdb) 
```
It is interesting that this seems to only happen when drawing the screen. After segfaulting the program froze in this state: 
![image](https://github.com/NixOS/nixpkgs/assets/22406910/c10f91f0-d01e-4ca1-a678-db962042a160)

And in the past I have noticed that it never segfaults if I never draw the window on the screen. I wonder if this is some Chromium weirdness on Wayland and not strictly the fault of 1Pass...? A lack of any sort of activity hinted by logs is also an indicator that maybe this is not 1Pass. But at this point I really do not know
