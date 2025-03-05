From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspeedcube: use fetchCargoVendor & 1.0.7 -> 1.0.12
Date: Wed, 05 Mar 2025 23:04:32 +0000
Message-ID: <387424.rc1982310874@nixpkgs.nixlore.dev>
In-Reply-To: <387424.patch.b6d691cfa05e@nixpkgs.nixlore.dev>
References: <387424@nixpkgs.nixlore.dev> <387424.patch.b6d691cfa05e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387424#discussion_r1982310874
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
> @@ -41,20 +41,18 @@
> [...]
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "key-names-1.5.1" = "sha256-ZO3mlCoUHCaMnxD2vQno6GNx0+JmwZ8OiqpyveiVfvc=";
> -    };
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    hash = "sha256-ebjkEWYeeXHuKQzqbMe8+zVol2vPyLiu7ke5Ng7gbs8=";
>    };

Same as https://github.com/NixOS/nixpkgs/pull/387431#discussion_r1982296664
