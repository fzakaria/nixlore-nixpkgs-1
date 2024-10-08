From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: allow jemalloc and mimalloc memory allocators
Date: Tue, 08 Oct 2024 11:12:52 +0000
Message-ID: <346938.rc1791679329@nixpkgs.nixlore.dev>
In-Reply-To: <346938.rc1791659826@nixpkgs.nixlore.dev>
References: <346938@nixpkgs.nixlore.dev> <346938.rc1791659826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346938#discussion_r1791679329
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -207,14 +207,14 @@ in
> [...]
>        assertion =
>          dhcpcd.enablePrivSep
> -          -> lib.elem config.environment.memoryAllocator.provider [ "libc" "scudo" ];
> +          -> lib.elem config.environment.memoryAllocator.provider [ "jemalloc" "libc" "mimalloc" "scudo" ];
>        message = ''
>          dhcpcd with privilege separation is incompatible with chosen system malloc.
> -          Currently only the `libc` and `scudo` allocators are known to work.
> +          Currently not support `graphene-hardened` allocator are known to work.

Thanks, fixed!
