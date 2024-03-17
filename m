From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:51:00 +0000
Message-ID: <296581.rc1527471307@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527458495@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527458495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527471307
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -13,7 +13,7 @@ let
>      "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin"
>  
>      # FreeBSD
> -    "i686-freebsd13" "x86_64-freebsd13"
> +    "i686-freebsd" "x86_64-freebsd"

Ok. Looks like the FreeBSD community is doing the same with their own tooling i.e. mixing kernel and userland versions:

```
poudriere is a BSD-licensed utility for creating and testing FreeBSD packages. It uses FreeBSD jails to set up isolated compilation environments. These jails can be used to build packages for versions of FreeBSD that are different from the system on which it is installed, and also to build packages for i386 if the host is an amd64 system. Once the packages are built, they are in a layout identical to the official mirrors. These packages are usable by [pkg(8)](https://man.freebsd.org/cgi/man.cgi?query=pkg&sektion=8&format=html) and other package management tools.
```
