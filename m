From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: Use pg_config from buildPackages if cross-compiling
Date: Mon, 29 Apr 2024 20:13:00 +0000
Message-ID: <304635.rc1583687222@nixpkgs.nixlore.dev>
In-Reply-To: <304635.patch.a1f23c877dcb@nixpkgs.nixlore.dev>
References: <304635@nixpkgs.nixlore.dev> <304635.patch.a1f23c877dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304635#discussion_r1583687222
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
>    };
>  
>    cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" "-DTAP_CHECKS=OFF" ]
> +    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
> +    [
> +      "-DPG_CONFIG=${buildPackages.postgresql}/bin/pg_config"

But wouldn't this `pg_config` print values for the buildPlatform postgresql in stead of the hostPlaform one?
