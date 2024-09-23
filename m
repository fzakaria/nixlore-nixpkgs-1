From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Mon, 23 Sep 2024 12:45:25 +0000
Message-ID: <341087.c2368113895@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2368113895
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on `x86_64-darwin` I’m afraid, both with `enableAll`:

```
limine> checking for clang (i686)... yes
limine> checking for ld.lld (i686)... yes
limine> checking for llvm-objcopy (i686)... yes
limine> checking for llvm-objdump (i686)... yes
limine> checking for llvm-readelf (i686)... yes
limine> checking for i686-unknown-none-gcc (i686)... no
limine> checking for i686-elf-gcc (i686)... no
limine> checking for i686-none-gcc (i686)... no
limine> checking for i686-none-elf-gcc (i686)... no
limine> checking for i686-unknown-none-elf-gcc (i686)... no
limine> checking for i686-linux-gnu-gcc (i686)... no
limine> checking for i686-pc-linux-gnu-gcc (i686)... no
limine> checking for i686-unknown-linux-gnu-gcc (i686)... no
limine> checking for x86_64-apple-darwin-gcc (i686)... no
limine> checking for gcc (i686)... no
limine> error: could not find any valid toolchain for target 'i686'
```

and without:

```
limine> checking for clang (x86_64)... yes
limine> checking for ld.lld (x86_64)... yes
limine> checking for llvm-objcopy (x86_64)... yes
limine> checking for llvm-objdump (x86_64)... yes
limine> checking for x86_64-unknown-none-gcc (x86_64)... no
limine> checking for x86_64-elf-gcc (x86_64)... no
limine> checking for x86_64-none-gcc (x86_64)... no
limine> checking for x86_64-none-elf-gcc (x86_64)... no
limine> checking for x86_64-unknown-none-elf-gcc (x86_64)... no
limine> checking for x86_64-linux-gnu-gcc (x86_64)... no
limine> checking for x86_64-pc-linux-gnu-gcc (x86_64)... no
limine> checking for x86_64-unknown-linux-gnu-gcc (x86_64)... no
limine> checking for x86_64-apple-darwin-gcc (x86_64)... no
limine> checking for gcc (x86_64)... no
limine> error: could not find any valid toolchain for target 'x86_64'
```
