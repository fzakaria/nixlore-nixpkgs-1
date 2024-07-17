From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: cannot launch: Segmentation fault
Date: Wed, 17 Jul 2024 16:17:36 +0000
Message-ID: <327860.c2233700670@nixpkgs.nixlore.dev>
In-Reply-To: <327860@nixpkgs.nixlore.dev>
References: <327860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327860#issuecomment-2233700670
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can determine that 655a58a72a6601292512670343087c2d75d859c1 is bad and  00d80d13810dbfea8ab4ed1009b09100cca86ba8 is good.

Since there is a Python package build failure between these two commits, bisect is almost impossible.

`strace` result seems to not support missing `libxcb-icccm.so.4`

coredump backtrace:
```
#0  __strlen_evex () at ../sysdeps/x86_64/multiarch/strlen-evex-base.S:81
No locals.
#1  0x000063592f4f027c in ?? ()
No symbol table info available.
#2  0x000063592f4f2c56 in ?? ()
No symbol table info available.
#3  0x000063592f4f92b9 in ?? ()
No symbol table info available.
#4  0x000063592f1f1ce3 in ?? ()
No symbol table info available.
#5  0x000063592f1f32f5 in ?? ()
No symbol table info available.
#6  0x000063592efedeb6 in ?? ()
No symbol table info available.
#7  0x000063592edbcf33 in ?? ()
No symbol table info available.
#8  0x00007b2fa5c74a42 in start_thread (arg=<optimized out>) at pthread_create.c:447
        ret = <optimized out>
        pd = <optimized out>
        out = <optimized out>
        unwind_buf = {cancel_jmp_buf = {{jmp_buf = {135443649660608, -4459628139538850994, -1176, 
                0, 135443660137296, 135444594868224, 3765830529785748302, 3765990445290052430}, 
              mask_was_saved = 0}}, priv = {pad = {0x0, 0x0, 0x0, 0x0}, data = {prev = 0x0, 
              cleanup = 0x0, canceltype = 0}}}
        not_first_call = <optimized out>
#9  0x00007b2fa5cf405c in clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78
No locals.
```
