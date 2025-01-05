From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 05 Jan 2025 05:16:17 +0000
Message-ID: <369283.rc1903198356@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1902068363@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1902068363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1903198356
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
> @@ -0,0 +1,46 @@
> [...]
> +          for path in $(find $out -type l); do
> +            mv $path $TYPST_LIB
> +          done
> +
> +          cp -r ${typst}/share $out/share
> +          mkdir -p $out/bin
> +
> +          makeWrapper "${typst}/bin/typst" "$out/bin/typst" --set XDG_CACHE_HOME $_XDG_CACHE_HOME

The flag is already available in 0.12.0, I use it everyday :)
e.g., https://github.com/drupol/cv/blob/51d5e9a119780062a91bad370c7e0ca0efe00fc0/flake.nix#L67
