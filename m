From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybird: small cleanup
Date: Sun, 09 Feb 2025 17:08:56 +0000
Message-ID: <379176.rc1948151180@nixpkgs.nixlore.dev>
In-Reply-To: <379176.patch.c3df4c92ef45@nixpkgs.nixlore.dev>
References: <379176@nixpkgs.nixlore.dev> <379176.patch.c3df4c92ef45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379176#discussion_r1948151180
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -96,50 +96,58 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Disable network operations
> -    "-DSERENITY_CACHE_DIR=Caches"
> -    "-DENABLE_NETWORK_DOWNLOADS=OFF"
> -  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
> -    "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
> -  ];
> +  buildInputs =
> +

Why this extra line here?
