From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-desktop: add darwin to platforms
Date: Sat, 07 Jun 2025 13:36:19 +0000
Message-ID: <412304.c2952497351@nixpkgs.nixlore.dev>
In-Reply-To: <412304@nixpkgs.nixlore.dev>
References: <412304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412304#issuecomment-2952497351
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be instead, set on electron?

The challenge is that we pick `electron.source` or `electron-bin` depending on the platform:

```
nix eval nixpkgs#element-desktop.meta.platforms --eval-system aarch64-darwin
[ "x86_64-darwin" "x86_64-linux" "armv7l-linux" "aarch64-linux" "aarch64-darwin" ]

nix eval nixpkgs#element-desktop.meta.platforms --eval-system aarch64-linux
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ]
```
