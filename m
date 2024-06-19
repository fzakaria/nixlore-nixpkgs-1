From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Wed, 19 Jun 2024 18:29:01 +0000
Message-ID: <320597.c2179286136@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2179286136
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I actually do see it now but not how I originally thought.

```
GLIBC_TUNABLES=glibc.cpu.hwcaps=SHSTK strace ./result/bin/gqrx 2>&1 | grep prctl
arch_prctl(ARCH_SET_FS, 0x7f849aa68740) = 0
arch_prctl(ARCH_SHSTK_ENABLE, 0x1)      = 0
arch_prctl(ARCH_SHSTK_STATUS, 0x7fffc5c5d400) = 0
arch_prctl(ARCH_SET_FS, 0x7f0cf80e2f40) = 0
```

```
strace ./result/bin/gqrx 2>&1 | grep prctl
arch_prctl(ARCH_SET_FS, 0x7fa38e6a8740) = 0
arch_prctl(ARCH_SET_FS, 0x7fe76625bf40) = 0
```

Per https://docs.kernel.org/next/x86/shstk.html#proc-status it may not be enabled though?

> To check if an application is actually running with shadow stack, the user can read the /proc/$PID/status. It will report “wrss” or “shstk” depending on what is enabled.

Nothing there.
