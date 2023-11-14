From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rmrl: add patch to fix xdg import
Date: Tue, 14 Nov 2023 09:51:34 +0000
Message-ID: <267385.rc1392304040@nixpkgs.nixlore.dev>
In-Reply-To: <267385.patch.cba69cc17dec@nixpkgs.nixlore.dev>
References: <267385@nixpkgs.nixlore.dev> <267385.patch.cba69cc17dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267385#discussion_r1392304040
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
> @@ -13,18 +14,23 @@
> [...]
>      hash = "sha256-13pMfRe2McWDpBTlJy/TBT0W5wyd0EXDoocxeIzmqCo=";
>    };
>  
> +  patches = fetchpatch {
> +    name = "use_xdg_base_dirs.patch";
> +    url = "https://github.com/naturale0/rmrl/commit/6ec915514303d631257a8f9e13fe02a6a8d943a8.patch";
> +    hash = "sha256-SYUbzYMwFcgDEOHYvPdHrbWSErUoxg4DSiMOunorGB4=";
> +  };

This patch fixes it for nixpkgs, but I think it breaks upstream.
