From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Mon, 13 Nov 2023 15:43:40 +0000
Message-ID: <267239.rc1391292891@nixpkgs.nixlore.dev>
In-Reply-To: <267239.patch.d8c0280c4120@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.patch.d8c0280c4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1391292891
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    owner = "veloren";
> +    repo = "veloren";
> +    inherit rev;
> +    hash = "sha256-TKs/WT5S1hUBd9Y7AivFwbhlMI92GA5Auaevrjnx1cE=";
> +  };
> +
> +  # Game assets, should not to be cached by hydra
> +  assets = lib.dontDistribute (runCommand "veloren-assets" {} ''

Note: I'm [told](https://matrix.to/#/%23dev%3Anixos.org/%24zw9una3U1xAgRtK-kmsdhMKb4deACquUjELl2nxV0qY?via=maxwell.ydns.eu&via=matrix.org&via=snug.si&via=turbo.ooo) this is probably not going to work.
Anyway, the assets are just 321MB, which I suppose is acceptable for the cache.
