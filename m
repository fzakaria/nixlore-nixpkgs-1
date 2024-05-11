From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Sat, 11 May 2024 07:16:58 +0000
Message-ID: <308801.c2105609075@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2105609075
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust supports cross-compilation to more platforms than it supports running the compiler on, but the latter is what would be important for switch-to-configuration.  Otherwise, we'd be completely removing the ability to switch configurations on those systems, since that system wouldn't be cross-compiled.

So systems supported by Nixpkgs that would potentially lose out on being able to self-host NixOS from this change would be:

```
nix-repl> lib.subtractLists rustc.meta.platforms lib.platforms.linux
[
  "armv5tel-linux"
  "armv7a-linux"
  "m68k-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "riscv32-linux"
  "s390-linux"
]
```

Some of these, like microblaze and s390, likely can't even build all of NixOS anyway.  MIPS definitely has actual users (one use case I think is NixOS on a router, but I don't really know) and I'm pretty sure armv7 does too, although that might be armv7l and it wouldn't surprise me if most of those systems were cross-compiled.
