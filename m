From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama (aarch64-darwin, sandbox)
Date: Sat, 01 Mar 2025 21:07:05 +0000
Message-ID: <345333.c2692419911@nixpkgs.nixlore.dev>
In-Reply-To: <345333@nixpkgs.nixlore.dev>
References: <345333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345333#issuecomment-2692419911
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently succeeds in hydra but still fails locally with a strict sandbox

https://hydra.nixos.org/build/285587019

```console
$ nix build  --rebuild    --option sandbox true     --option extra-sandbox-paths ''     github:nixos/nixpkgs/master#ollama
error: builder for '/nix/store/r73rz1f8np02skvvfa0vh1fxkzw5g56f-ollama-0.5.12.drv' failed with exit code 1;
       last 25 log lines:
       > r11     0x1ffe2000000000
       > r12     0x600003b49d38
       > r13     0x60002000000102
       > r14     0x1000002032081a1
       > r15     0x2032081a0
       > r16     0x1998f59f8
       > r17     0x20b82ab58
       > r18     0x0
       > r19     0x0
       > r20     0x0
       > r21     0x3
       > r22     0x13
       > r23     0x3cb9d69707
       > r24     0x8e41dc0be9fcd734
       > r25     0xbe71521dac
       > r26     0x100e13690
       > r27     0x820
       > r28     0x100f63380
       > r29     0x16f2307a0
       > lr      0x1998f5a7c
       > sp      0x16f230790
       > pc      0x199ad4ed8
       > fault   0x199ad4ed8
       > FAIL   github.com/ollama/ollama/discover       0.181s
       > FAIL
       For full logs, run 'nix log /nix/store/r73rz1f8np02skvvfa0vh1fxkzw5g56f-ollama-0.5.12.drv'.
```
