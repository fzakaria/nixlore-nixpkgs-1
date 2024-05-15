From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Wed, 15 May 2024 08:17:28 +0000
Message-ID: <311789.rc1601170053@nixpkgs.nixlore.dev>
In-Reply-To: <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev> <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#discussion_r1601170053
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -193,6 +193,7 @@ with pkgs;
>        pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
>        autoPatchelfScript = ../build-support/setup-hooks/auto-patchelf.py;
>      };
> +    meta.platforms = lib.platforms.linux ++ lib.platforms.freebsd;

Is this necessary?  I already see FreeBSD in there:

```
nix-repl> autoPatchelfHook.meta.platforms
[
  "aarch64-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
  "x86_64-linux"
  "i686-freebsd"
  "x86_64-freebsd"
]
```
