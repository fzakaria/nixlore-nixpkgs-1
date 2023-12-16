From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Sat, 16 Dec 2023 02:23:28 +0000
Message-ID: <274565.c1858684665@nixpkgs.nixlore.dev>
In-Reply-To: <274565@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#issuecomment-1858684665
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate on that?

`nix build '.#pkgsCross.aarch64-multiplatform.bonsai'`

1. `HAREPATH` has to manually be set to the third-party hare packages (hare-json, hare-ev), else harec can't find them:
```
> hare build  -o bonsaid cmd/bonsaid/
> Error: /build/source/bonsai: encoding::json: Module not found
```

2. `HARE_TARGET_FLAGS` has to manually be set to "-a aarch64"`, else hare generates x86 assembly and qbe (correctly) fails on that:
```
Error: unknown mnemonic `pushq' -- `pushq %rbp'
Error: unknown mnemonic `movq' -- `movq %rsp,%rbp'
...
``` 

when i looked several months ago the nixpkgs hare setup hook is supposed to do (1) for you, but it only sees hare packages which are in `nativeBuildInputs`, not `buildInputs`. (2) probably belongs in the setup hook, but i wasn't sure if HARE_TARGET_FLAGS is supported universally by hare, or if that was something in the bonsai Makefile reading that variable.

i'll try out your solution here later when i have a bit more time.
