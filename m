From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Tue, 23 Jan 2024 14:02:08 +0000
Message-ID: <277456.rc1463328793@nixpkgs.nixlore.dev>
In-Reply-To: <277456.patch.79facd2bb623@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.patch.79facd2bb623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1463328793
X-GitHub-Login: Radvendii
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

If I understand correctly, we are symlinking these so that *at runtime* they point to the *dataDir*. They don't have to exist at build time at all.

I think it's worth putting a comment explaining what's going on. It took me a few attempts to figure it out.
