From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.6.4 -> 0.6.5
Date: Sat, 14 Sep 2024 21:56:56 +0000
Message-ID: <341674.c2351172084@nixpkgs.nixlore.dev>
In-Reply-To: <341674@nixpkgs.nixlore.dev>
References: <341674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341674#issuecomment-2351172084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing with:
```
...
          tracing_subscriber.ec056020e7b8cd5e-cgu.07:(.text._ZN4core3ptr42drop_in_place$LT$std..io..error..Error$GT$17hf9da2e6f131ca017E.llvm.1858921144840505084+0x6a): undefined reference to `sdallocx'
          /nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: tracing_subscriber.ec056020e7b8cd5e-cgu.07:(.text._ZN4core3ptr42drop_in_place$LT$std..io..error..Error$GT$17hf9da2e6f131ca017E.llvm.1858921144840505084+0x85): undefined reference to `sdallocx'
          /nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: tracing_subscriber.ec056020e7b8cd5e-cgu.07:(.text._ZN4core3ptr42drop_in_place$LT$std..io..error..Error$GT$17hf9da2e6f131ca017E.llvm.1858921144840505084+0xb4): undefined reference to `sdallocx'
          /nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/ruff-fe24bed45e65f118.tracing_subscriber-c0d529402cf3a3aa.tracing_subscriber.ec056020e7b8cd5e-cgu.07.rcgu.o.rcgu.o:tracing_subscriber.ec056020e7b8cd5e-cgu.07:(.text._ZN4core3ptr42drop_in_place$LT$std..io..error..Error$GT$17hf9da2e6f131ca017E.llvm.1858921144840505084+0xc4): more undefined references to `sdallocx' follow
...
```

Full log: https://paste.glepage.com/upload/otter-snail-shark
This issue might be related: https://github.com/astral-sh/ruff/issues/9933
