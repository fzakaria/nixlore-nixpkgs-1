From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riscv64-embedded fails to link anything, discovered as spike build failure
Date: Fri, 17 Nov 2023 01:14:02 +0000
Message-ID: <267859.c1815580133@nixpkgs.nixlore.dev>
In-Reply-To: <267859@nixpkgs.nixlore.dev>
References: <267859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267859#issuecomment-1815580133
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected here: https://github.com/NixOS/nixpkgs/commit/1e47c87fd239258c2e5e8259765053c24b5f50d9

Repro:
```
# builds
nix shell https://github.com/NixOS/nixpkgs/archive/1e47c87fd239258c2e5e8259765053c24b5f50d9.zip#pkgsCross.riscv32-embedded.riscv-pk
# fails to build due to this configure error
nix shell https://github.com/NixOS/nixpkgs/archive/4c5a455ca5c09a15edca42e83e8b65773da4394a.zip#pkgsCross.riscv32-embedded.riscv-pk
```
I think https://github.com/NixOS/nixpkgs/commit/1e47c87fd239258c2e5e8259765053c24b5f50d9 may not take into account the fact that, with standalone `none`/`eabi` toolchains, you actually need those built with the compiler. Maybe we add an optional argument for such platforms? Let me know what you think @amjoseph-nixpkgs
