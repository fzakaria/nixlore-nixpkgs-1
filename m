From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Sun, 09 Mar 2025 12:05:06 +0000
Message-ID: <387727.rc1986305271@nixpkgs.nixlore.dev>
In-Reply-To: <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1986305271
X-GitHub-Login: wolfgangwalther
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

This approach will probably also break with overrides, right?

So when I do `pkgsCross.[freebsd...].postgresql.override { [... toggle some flags ...] }`, then the native pg_config will still be taken from a derivation without those flags toggled.
