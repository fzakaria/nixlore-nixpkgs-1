From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Sun, 01 Sep 2024 13:53:39 +0000
Message-ID: <333221.rc1740110156@nixpkgs.nixlore.dev>
In-Reply-To: <333221.rc1737995289@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev> <333221.rc1737995289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1740110156
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -3,46 +3,54 @@
> [...]
>      setuptools
> -    cython_0
> +    cython
> +    numpy
>    ];
> 
> -  propagatedBuildInputs = [ numpy ];
> +  dependencies = [ numpy ];

We plan to separate build dependencies and runtime dependencies in the future. https://github.com/NixOS/nixpkgs/issues/272178
So, we need to add numpy to both build-system and dependencies.
