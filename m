From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elfutils (i686-linux)
Date: Fri, 02 Aug 2024 06:01:55 +0000
Message-ID: <329218.c2264624543@nixpkgs.nixlore.dev>
In-Reply-To: <329218@nixpkgs.nixlore.dev>
References: <329218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329218#issuecomment-2264624543
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try to diff your log against it to see where the discrepancy crops up.

The log diff did not reveal anything substantial, but fortunately I was able to figure out what the problem was.

> Might be related to the abilty to collect crash dumps.

I've looked into the test and checked that the crash dumps / stack traces were actually working fine.

Here's the long explanation of the root cause of this issue (and a TL;DR summary at the end):

# Long explanation

The test that was failing was performing a `raise()` call, then doing a stack trace, then checking to see if the stack trace contained what was expected.

The test failed because it found an unexpected call to a function called `_dl_sysinfo_int80` within the stack trace, in-between the calll to `raise()` and the kernel entry-point. What is this `_dl_sysinfo_int80` function? It's just a function that performs the `int 0x80` instruction, which is the old and slow way of performing a system call in i686, which works on all x86-32 CPUs (and x86-64 CPUs in 32-bit mode).

Why was this C program in the elfutils test suite using the old and slow way of performing system calls instead of the new, faster way that modern CPUs support? Well, glibc by default uses the slow way of performing system calls for compatibility reasons, unless the kernel provides special code to perform these system calls. This mechanism of the kernel providing special code to userspace is called [vDSO](https://en.wikipedia.org/wiki/VDSO).

Why was my kernel not providing this special code to userspace? Well, that's because I was using the `vdso32=0` kernel command-line parameter. Why was I using this kernel parameter? Because [it was recommended in this page](https://kspp.github.io/Recommended_Settings#x86_64-1), for security reasons.

It turns out this kernel command-line parameter is a bit overly-aggressive. The page above recommends it just to make sure that the functionality provided by [`COMPAT_VDSO`](https://cateee.net/lkddb/web-lkddb/COMPAT_VDSO.html) (which, on x86-64, is now a useless kernel option with questionable security implications) is really disabled, but since my kernel config disables this option and nixpkgs already makes sure that the resulting kernel config options match what were really configured, it's not really necessary to completely disable vDSO for 32-bit applications just to make sure that `COMPAT_VDSO` is not accidentally enabled.

# TL;DR summary

The [kernel security hardening wiki page](https://kspp.github.io/Recommended_Settings#x86_64-1) recommended the kernel command-line parameter `vdso32=0`, but 1) it turns out that this parameter is unnecessary if `COMPAT_VDSO` is disabled in the kernel config, and 2) this parameter makes system calls for 32-bit applications slower, and 3) this parameter breaks the elfutils test because elfutils was not expecting a test program to be using the old, slow way of performing system calls.

Anyway, I will now close this issue since elfutils now builds fine for me after removing the `vdso32=0` kernel parameter.
