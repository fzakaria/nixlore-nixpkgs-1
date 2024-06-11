From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: Use pg_config from buildPackages if cross-compiling
Date: Tue, 11 Jun 2024 16:56:50 +0000
Message-ID: <304635.rc1635209465@nixpkgs.nixlore.dev>
In-Reply-To: <304635.rc1583687222@nixpkgs.nixlore.dev>
References: <304635@nixpkgs.nixlore.dev> <304635.rc1583687222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304635#discussion_r1635209465
X-GitHub-Login: proski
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

You are right. A better approach is needed. Closing this PR.
