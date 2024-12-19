From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Thu, 19 Dec 2024 07:01:15 +0000
Message-ID: <351002.rc1891245213@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1890326510@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1890326510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1891245213
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -24,10 +24,21 @@ in
> [...]
>            ](https://www.kernel.org/doc/Documentation/blockdev/zram.txt).
> +
> +          If you intend to use swap on-disk as well, then instead of using zramSwap,
> +          consider enabling
> +          [zswap](https://www.kernel.org/doc/html/latest/admin-guide/mm/zswap.html).
> +          Zswap applies more suitable heuristics in this case when using disk swap.
> +
> +          Zswap can be enabled using `boot.kernelParams = [ "zswap.enabled=1" ];`.

What I really don't like is that we have information in the zram docs that's not very relevant to zram, and we could have automation take care of this instead of relying on users to read things (which they never do).
