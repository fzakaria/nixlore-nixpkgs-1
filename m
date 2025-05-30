From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Fri, 30 May 2025 12:47:21 +0000
Message-ID: <394294.rc2115865839@nixpkgs.nixlore.dev>
In-Reply-To: <394294.rc2115837283@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev> <394294.rc2115837283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#discussion_r2115865839
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -38,6 +38,34 @@ let
> [...]
> +    stdenv.targetPlatform.config
> +    "aarch64-unknown-linux-gnu"
> +    "alpha-unknown-linux-gnu"
> +    "arm-unknown-linux-gnu"
> +    "avr-unknown-linux-gnu"
> +    "cris-unknown-linux-gnu"
> +    "hppa-unknown-linux-gnu"
> +    "i386-unknown-linux-gnu"

Going by [configure.tgt](https://sourceware.org/git/?p=binutils-gdb.git;a=blob;f=gas/configure.tgt;h=7c81bffa16bf1793357ecdf37b172fbc21b51e06;hb=HEAD#l64) it looks like they're identical for Gas.

> since they’re not necessarily identical outside of `gas`?

The thing is that in Nixpkgs I think they are, since we always normalize to i686.
