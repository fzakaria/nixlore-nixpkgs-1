From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Sat, 03 Feb 2024 14:01:14 +0000
Message-ID: <277456.rc1477069341@nixpkgs.nixlore.dev>
In-Reply-To: <277456.rc1463328793@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.rc1463328793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1477069341
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -149,9 +137,11 @@ stdenv.mkDerivation {
> [...]
> -    cp ${databaseConfig} $out/config/database.yml
> -    cp ${secretsConfig} $out/config/secrets.yml
> -    sed -i -e "s|info|debug|" $out/config/environments/production.rb
> +    rm -rf $out/config/database.yml $out/config/secrets.yml $out/tmp $out/log
> +    ln -s ${dataDir}/config/database.yml $out/config/database.yml
> +    ln -s ${dataDir}/config/secrets.yml $out/config/secrets.yml
> +    ln -s ${dataDir}/tmp $out/tmp
> +    ln -s ${dataDir}/log $out/log

I have added a comment there to make this more clear.
