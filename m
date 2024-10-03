From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Thu, 03 Oct 2024 16:58:00 +0000
Message-ID: <344665.c2391895593@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2391895593
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running a LTO kernel on my laptop without apparent issues:

```console
❯ sudo dmesg | grep clang
[    0.000000] Linux version 6.11.1 (nixbld@localhost) (clang version 18.1.8, LLD 18.1.8) #1-NixOS SMP Mon Sep 30 14:31:09 UTC 2024

~ 
❯ zgrep LTO_CLANG /proc/config.gz
CONFIG_LTO_CLANG=y
CONFIG_ARCH_SUPPORTS_LTO_CLANG=y
CONFIG_ARCH_SUPPORTS_LTO_CLANG_THIN=y
CONFIG_HAS_LTO_CLANG=y
CONFIG_LTO_CLANG_FULL=y
# CONFIG_LTO_CLANG_THIN is not set

```
