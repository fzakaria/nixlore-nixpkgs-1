From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: refactor `postgresqlVersions` attribute & tests
Date: Sun, 26 Jan 2025 17:48:27 +0000
Message-ID: <377048.rc1929831761@nixpkgs.nixlore.dev>
In-Reply-To: <377048.patch.eb96c8dc5b69@nixpkgs.nixlore.dev>
References: <377048@nixpkgs.nixlore.dev> <377048.patch.eb96c8dc5b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377048#discussion_r1929831761
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11690,8 +11690,9 @@ with pkgs;
>  
>    postgresqlVersions = import ../servers/sql/postgresql pkgs;
>    inherit (postgresqlVersions)
> -    libpq
> +    libpq;
>  
> +  inherit (postgresqlVersions.servers)

I find the `postgresqlVersions.libpq` thing, that I introduced, quite odd to have. How about returning this from default.nix:

```nix
{
  libpq = ...,
  postgresqlVersions = ...
}
```

and then doing:

```nix
inherit (import ../servers/sql/postgresql pkgs)
  libpq
  postgresqlVersions
;

inherit (postgresqlVersions)
  ...
```

instead?

This feels more "right".
