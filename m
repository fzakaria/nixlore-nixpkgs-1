From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: add rule-set
Date: Wed, 10 Apr 2024 13:36:53 +0000
Message-ID: <300867.rc1559452271@nixpkgs.nixlore.dev>
In-Reply-To: <300867.patch.3536f166827d@nixpkgs.nixlore.dev>
References: <300867@nixpkgs.nixlore.dev> <300867.patch.3536f166827d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300867#discussion_r1559452271
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/sing-geoip/default.nix b/pkgs/data/misc/sing-geoip/default.nix
> @@ -8,38 +8,41 @@
> [...]
> -  nativeBuildInputs = [ generator ];
> -
>    buildPhase = ''
>      runHook preBuild
>  
> -    ${pname} ${dbip-country-lite.mmdb} geoip.db
> -    ${pname} ${dbip-country-lite.mmdb} geoip-cn.db cn
> +    ${lib.getExe generator} ${dbip-country-lite.mmdb}

This will very possibly break cross compilation. I'd recommend still add `nativeBuildInputs` and not using store path directly.
