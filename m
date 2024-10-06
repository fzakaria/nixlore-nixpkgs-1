From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Sun, 06 Oct 2024 14:55:34 +0000
Message-ID: <345980.c2395468917@nixpkgs.nixlore.dev>
In-Reply-To: <345980@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#issuecomment-2395468917
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a potential fix by making the support for CONFIG_RUST by dsefault dependant on whether rustc supports the host platform.

For testing purposes, I decided to build it for powerpc64le (built successfully) and riscv64 which failed to build with

```
error: unknown argument: '-mno-riscv-attribute'
error: unsupported argument 'medany' to option '-mcmodel=' for target 'unknown'
error: unsupported option '-fpatchable-function-entry=4' for target 'unknown'
error: unknown target triple 'unknown'
```

This is known and apparently riscv specific: https://lore.kernel.org/lkml/31885EDD-EF6D-4EF1-94CA-276BA7A340B7@kernel.org/T/
Current recommendation is to not mix up GCC and rustc apparently. If you want me to, I can fix this in the upcoming days, but I'm not sure if we should delay a fix for a aarch64-linux, a tier1 architecture for that.

Anyways, is this (i.e. `availableOn`) the direction we want to go? cc @alyssais
