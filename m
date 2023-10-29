From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nuitka: 1.1.5 -> 1.8.4
Date: Sun, 29 Oct 2023 04:30:37 +0000
Message-ID: <264023.rc1375366851@nixpkgs.nixlore.dev>
In-Reply-To: <264023.patch.211bc94a8909@nixpkgs.nixlore.dev>
References: <264023@nixpkgs.nixlore.dev> <264023.patch.211bc94a8909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264023#discussion_r1375366851
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
> @@ -1,44 +1,37 @@
> [...]
> +    hash = "sha256-spa3V9KEjqmwnHSuxLLIu9hJk5PrRwNyOw72sfxBVKo=";
>    };
>  
> -  nativeCheckInputs = [ vmprof ];
> -  nativeBuildInputs = [ scons ];
> -  propagatedBuildInputs = [ chrpath ];
> +  nativeCheckInputs = [ ccache ordered-set ];
> +  nativeBuildInputs = [ setuptools ];

`ordered-set` should go to `propagatedBuildInputs` and we also need to add `zstandard`.

https://github.com/Nuitka/Nuitka/blob/5a2d18f027031a9b1b39e81ff3c03e08f0ca172b/setup.py#L360-L370
