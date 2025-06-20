From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: add darwin to platforms for non darwin platforms
Date: Fri, 20 Jun 2025 22:21:34 +0000
Message-ID: <412303.c2993039515@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303#issuecomment-2993039515
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mio-19 it doesn't make the lists of platforms _identical_ but it should make it so that evals on both platforms list darwin targets: https://github.com/booxter/nixpkgs/commit/cd1f47fe4ef6139d659826b92df49c5a21e83663

A more proper fix would have to go deeper, into electron package.

---

on darwin:

```
"platforms": [
    "x86_64-darwin",
    "x86_64-linux",
    "armv7l-linux",
    "aarch64-linux",
    "aarch64-darwin"
  ],
```

on linux:

```
"platforms": [
    "aarch64-linux",
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "i686-linux",
    "loongarch64-linux",
    "m68k-linux",
    "microblaze-linux",
    "microblazeel-linux",
    "mips-linux",
    "mips64-linux",
    "mips64el-linux",
    "mipsel-linux",
    "powerpc64-linux",
    "powerpc64le-linux",
    "riscv32-linux",
    "riscv64-linux",
    "s390-linux",
    "s390x-linux",
    "x86_64-linux",
    "x86_64-darwin",
    "aarch64-darwin"
  ],
```
