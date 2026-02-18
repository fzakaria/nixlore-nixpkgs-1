From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pony-corral: running `corral` exits with SIGILL
Date: Wed, 18 Feb 2026 00:18:49 +0000
Message-ID: <414174.c3917760521@nixpkgs.nixlore.dev>
In-Reply-To: <414174@nixpkgs.nixlore.dev>
References: <414174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414174#issuecomment-3917760521
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still valid.

The issue is with ponyc generating against "native" cpu instead of the broader x86-64 or equivalent.  So, if the package is built on a hydra with a CPU with more features than our user, it generates invalid code.

In the case below, avx.

Testing a fix now.
```
[nix-shell:~/projects/nixpkgs]$ lldb corral
(lldb) target create "corral"
Current executable set to '/nix/store/8cmmzcg00r3gh1pvk7i2m9jshmhv8dlw-corral-0.9.0/bin/corral' (x86_64).
(lldb) run
Process 790642 launched: '/nix/store/8cmmzcg00r3gh1pvk7i2m9jshmhv8dlw-corral-0.9.0/bin/corral' (x86_64)
Process 790642 stopped
* thread #44, name = 'corral', stop reason = signal SIGILL: illegal operand
    frame #0: 0x00005555555f6a49 corral`___lldb_unnamed_symbol_a2650 + 1017
corral`___lldb_unnamed_symbol_a2650:
->  0x5555555f6a49 <+1017>: vxorps %xmm0, %xmm0, %xmm0
    0x5555555f6a4d <+1021>: movq   %rbp, 0x68(%rsp)
    0x5555555f6a52 <+1026>: movq   %rdx, (%r14)
    0x5555555f6a55 <+1029>: movq   %rcx, 0x8(%rbp)
(lldb)
```
