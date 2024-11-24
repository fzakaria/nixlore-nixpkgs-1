From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Sun, 24 Nov 2024 17:12:10 +0000
Message-ID: <277456.rc1855495581@nixpkgs.nixlore.dev>
In-Reply-To: <277456.rc1463328793@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.rc1463328793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1855495581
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

This is normally also the way to handle the `dataDir` for big PHP-Packages. Just grep for `dataDir` in the pkgs and you will find many packages where this symlink-hack is used to rewrite the `dataDir` to its actual location.
