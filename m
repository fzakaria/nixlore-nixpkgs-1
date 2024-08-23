From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komac: 2.2.1 -> 2.5.0 + add HeitorAugustoLN as a maintainer
Date: Fri, 23 Aug 2024 16:13:33 +0000
Message-ID: <329482.rc1729211570@nixpkgs.nixlore.dev>
In-Reply-To: <329482.rc1728530061@nixpkgs.nixlore.dev>
References: <329482@nixpkgs.nixlore.dev> <329482.rc1728530061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329482#discussion_r1729211570
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -7,32 +7,42 @@
> [...]
>    ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
>      darwin.apple_sdk.frameworks.SystemConfiguration
>    ];
>  
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    ZSTD_SYS_USE_PKG_CONFIG = true;

Nice! This fixes the error. Tysm for finding out this solution
