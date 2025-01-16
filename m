From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 22:06:44 +0000
Message-ID: <369988.rc1919302312@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919176751@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919176751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919302312
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0010-Provide-mach-compatibility-headers-based-on-LLVM-s-h.patch b/pkgs/by-name/ld/ld64/patches/0010-Provide-mach-compatibility-headers-based-on-LLVM-s-h.patch
> @@ -0,0 +1,662 @@
> +From 74e5584dac17679413dcfee76d4df1943cca566b Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Wed, 13 Nov 2024 13:53:14 -0500
> +Subject: [PATCH 10/20] =?UTF-8?q?Provide=20mach=20compatibility=20headers?=

You can’t mix LLVM Mach-O headers and Darwin mach-o headers. LLVM does something similar internally. I tried using broader `using` statements, but that brought in too much stuff and broke the build in other ways.
