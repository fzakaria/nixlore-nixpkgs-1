From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sat, 07 Dec 2024 17:56:59 +0000
Message-ID: <352629.c2525261539@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#issuecomment-2525261539
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that belongs in lib/systems — it would make more sense as a Nixpkgs config option maybe.

You mean something like this?

```nix
import nixpkgs {
  localSystem = "x86_64-linux";
  crossSystem = "riscv32-none-elf";
  config = {
    hasExceptions = false;
    hasFilesystem = false;
    ...
  };
}
```

I don't quite follow, how would nixpkgs know which of the two systems (build or host) the config options apply to?

Also tbh. most of these options are determined by the libc, which is part of the platform. (E.g. you want `hasFilesystem = true` iff your libc has some implementation for `fopen`, etc.)
