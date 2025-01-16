From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 21:58:10 +0000
Message-ID: <369988.rc1919291092@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919172958@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919172958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919291092
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0003-Always-use-write-instead-of-mmap.patch b/pkgs/by-name/ld/ld64/patches/0003-Always-use-write-instead-of-mmap.patch
> @@ -0,0 +1,50 @@
> [...]
> +--- a/src/ld/OutputFile.cpp
> ++++ b/src/ld/OutputFile.cpp
> +@@ -57,7 +57,7 @@ extern "C" {
> +
> + #include <CommonCrypto/CommonDigest.h>
> + #include <AvailabilityMacros.h>
> +-#include <System/machine/cpu_capabilities.h>
> ++

These three headers are set off by themselves in the file. This patch deletes one of them, preserving the structure.
