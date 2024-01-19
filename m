From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.0 -> 6.2.12
Date: Fri, 19 Jan 2024 11:26:19 +0000
Message-ID: <281996.rc1458838624@nixpkgs.nixlore.dev>
In-Reply-To: <281996.patch.8ef7c0b86ad7@nixpkgs.nixlore.dev>
References: <281996@nixpkgs.nixlore.dev> <281996.patch.8ef7c0b86ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281996#discussion_r1458838624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -95,21 +95,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "-DLOGDIR=/var/lib/manticoresearch/log"
> +    "-DRUNDIR=/var/run/manticoresearch"
>    ];
>  
> +  postFixup = ''
> +    mkdir -p $out/lib/systemd/system
> +    cp ${finalAttrs.src}/dist/deb/manticore.service.in $out/lib/systemd/system/manticore.service
> +    substituteInPlace $out/lib/systemd/system/manticore.service \

bummer that this is only installed when building a deb or rpm https://github.com/search?q=repo%3Amanticoresoftware%2Fmanticoresearch%20manticore.service.in&type=code
