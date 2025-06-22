From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.192 -> 0.193
Date: Sun, 22 Jun 2025 20:00:01 +0000
Message-ID: <402441.c2994416102@nixpkgs.nixlore.dev>
In-Reply-To: <402441@nixpkgs.nixlore.dev>
References: <402441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402441#issuecomment-2994416102
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi probably `cxx-header-collision.patch` is not working now, it is not compiling on llvm 

```
elfutils> applying patch /nix/store/919ppf60bjcpm3cnc9mzsaq2qwpnqm8x-cxx-header-collision.patch
elfutils> patching file config/eu-common.am
elfutils> patching file config/eu.am
elfutils> Hunk #2 FAILED at 31.
elfutils> 1 out of 2 hunks FAILED -- saving rejects to file config/eu.am.rej
elfutils> patching file src/Makefile.am
elfutils> Hunk #1 FAILED at 16.
elfutils> 1 out of 1 hunk FAILED -- saving rejects to file src/Makefile.am.rej
```

full log:
```
[root@host1:~]# nix build github:nixos/nixpkgs/nixpkgs-unstable#pkgsLLVM.elfutils
error: builder for '/nix/store/cp1l2khzrw41xxb0m516wsfk2yvjwqjg-elfutils-x86_64-unknown-linux-gnu-0.193.drv' failed with exit code 1;
       last 25 log lines:
       > Hunk #1 succeeded at 659 (offset 28 lines).
       > applying patch /nix/store/9lfh9b2b5x2wxscq0kw4k1m61p8yqn9w-fix-aarch64_fregs.patch
       > patching file backends/aarch64_initreg.c
       > Hunk #1 succeeded at 115 (offset 33 lines).
       > applying patch /nix/store/vg5dsxxj9ayfgn35x0d04sdih8035rr4-musl-asm-ptrace-h.patch
       > patching file backends/ppc_initreg.c
       > Hunk #1 succeeded at 33 with fuzz 2 (offset 1 line).
       > applying patch /nix/store/hi3j97v910lh9rfr44j9bckj56rm03gd-musl-macros.patch
       > patching file lib/libeu.h
       > patching file src/arlib.h
       > patching file src/strip.c
       > Hunk #1 succeeded at 45 (offset -1 lines).
       > patching file src/elfcompress.c
       > Hunk #1 succeeded at 37 with fuzz 2 (offset 2 lines).
       > applying patch /nix/store/n0q1n3zcig79inm4jbl175pnpsm5axgf-musl-strndupa.patch
       > patching file src/unstrip.c
       > Hunk #1 succeeded at 51 with fuzz 2 (offset -5 lines).
       > applying patch /nix/store/919ppf60bjcpm3cnc9mzsaq2qwpnqm8x-cxx-header-collision.patch
       > patching file config/eu-common.am
       > patching file config/eu.am
       > Hunk #2 FAILED at 31.
       > 1 out of 2 hunks FAILED -- saving rejects to file config/eu.am.rej
       > patching file src/Makefile.am
       > Hunk #1 FAILED at 16.
       > 1 out of 1 hunk FAILED -- saving rejects to file src/Makefile.am.rej
       For full logs, run 'nix log /nix/store/cp1l2khzrw41xxb0m516wsfk2yvjwqjg-elfutils-x86_64-unknown-linux-gnu-0.193.drv'.
       ```
