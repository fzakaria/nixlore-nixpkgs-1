From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: add rule-set
Date: Mon, 08 Apr 2024 15:31:01 +0000
Message-ID: <300867.rc1556045651@nixpkgs.nixlore.dev>
In-Reply-To: <300867.patch.3536f166827d@nixpkgs.nixlore.dev>
References: <300867@nixpkgs.nixlore.dev> <300867.patch.3536f166827d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300867#discussion_r1556045651
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/sing-geoip/default.nix b/pkgs/data/misc/sing-geoip/default.nix
> @@ -38,8 +43,7 @@ stdenvNoCC.mkDerivation rec {
>    buildPhase = ''
>      runHook preBuild
>  
> -    ${pname} ${dbip-country-lite.mmdb} geoip.db
> -    ${pname} ${dbip-country-lite.mmdb} geoip-cn.db cn
> +    ${pname} ${dbip-country-lite.mmdb}

It's actually not good to use `pname`. Would be better to use `meta.mainProgram` from generator (which should be set). Also using the same `pname` for the generator and data is not a good idea.
