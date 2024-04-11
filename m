From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc (cross-compiled from Darwin)
Date: Thu, 11 Apr 2024 07:57:12 +0000
Message-ID: <303193.c2049139197@nixpkgs.nixlore.dev>
In-Reply-To: <303193@nixpkgs.nixlore.dev>
References: <303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303193#issuecomment-2049139197
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw this still breaks:

```
error: builder for '/nix/store/iaqdphfr73cwkrqvm8ba1gr0xrclq9s8-glibc-nolibgcc-x86_64-unknown-linux-gnu-2.39-5.drv' failed with exit code 1;
       last 10 log lines:
       > patching file advisories/GLIBC-SA-2024-0003
       > patching file advisories/README
       > File ADVISORIES is not a regular file -- refusing to patch
       > 1 out of 1 hunk ignored -- saving rejects to file ADVISORIES.rej
       > patching file sysdeps/arm/dl-machine.h
       > patching file sysdeps/unix/sysv/linux/mips/clone3.S
       > patching file sysdeps/mips/mips64/libm-test-ulps
       > patching file sysdeps/unix/sysv/linux/s390/s390-32/clone.S
       > patching file sysdeps/unix/sysv/linux/s390/s390-64/clone.S
       > patching file sysdeps/unix/sysv/linux/tst-clone.c
       For full logs, run 'nix log /nix/store/iaqdphfr73cwkrqvm8ba1gr0xrclq9s8-glibc-nolibgcc-x86_64-unknown-linux-gnu-2.39-5.drv'.
```

I don't think we even do something with the advisories stuff. Perhaps we should just drop the commits from the patchset?

That said, the filterdiff idea I had before won't work out anyways for the same reason we can't use fetchpatch here.

EDIT: `uname -a` for completeness sake:
```
Darwin frickellinux.local 23.4.0 Darwin Kernel Version 23.4.0: Fri Mar 15 00:12:49 PDT 2024; root:xnu-10063.101.17~1/RELEASE_ARM64_T6020 arm64
```
