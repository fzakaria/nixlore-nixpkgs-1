From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Mon, 10 Mar 2025 20:06:43 +0000
Message-ID: <387727.rc1987946233@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1986305271@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1986305271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1987946233
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -127,6 +129,9 @@ let
>            stdenv;
>  
>        pg_config = writeShellScriptBin "pg_config" (builtins.readFile ./pg_config.sh);
> +
> +      nativeBuild =
> +        buildPackages."postgresql_${lib.versions.major version}${lib.optionalString jitSupport "_jit"}";

Indeed. This approach is predicated on the assumption that the paths are the only thing that are essential. So far this is correct, but critically, I have been only compiling pgrx (rust) plugins.
