From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appium-inspector: 2024.12.1 -> 2025.3.1
Date: Mon, 24 Mar 2025 12:18:48 +0000
Message-ID: <391819.c2747938269@nixpkgs.nixlore.dev>
In-Reply-To: <391819@nixpkgs.nixlore.dev>
References: <391819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391819#issuecomment-2747938269
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see what the problem is, `electron_34.meta.platforms` evaluates to different platforms, depending on what hostPlatform you're evaluating for.
```
$ nix-instantiate --eval -A electron_34.meta.platforms --system aarch64-darwin
[ "x86_64-darwin" "x86_64-linux" "armv7l-linux" "aarch64-linux" "aarch64-darwin" ]
$ nix-instantiate --eval -A electron_34.meta.platforms --system x86_64-linux
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ]
```
