From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.whenever: 0.5.2 -> 0.6.1
Date: Fri, 05 Jul 2024 02:41:57 +0000
Message-ID: <324631.rc1666173794@nixpkgs.nixlore.dev>
In-Reply-To: <324631.patch.8d9ef57935f3@nixpkgs.nixlore.dev>
References: <324631@nixpkgs.nixlore.dev> <324631.patch.8d9ef57935f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324631#discussion_r1666173794
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
> @@ -14,38 +17,52 @@
> [...]
> +    setuptools-rust
> +    rustPlatform.cargoSetupHook
> +    cargo
> +    rustc
> +  ];
>  
> -  dependencies = [ tzdata ] ++ lib.optionals (pythonOlder "3.9") [ backports-zoneinfo ];
> +  dependencies = [ tzdata ];

I don't think we need `tzdata` for unix/linux.
https://github.com/ariebovenberg/whenever/blob/66592b4d218393772ce1bdfbd987ab231a8ece49/pyproject.toml#L29-L31
