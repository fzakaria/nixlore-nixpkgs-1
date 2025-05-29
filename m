From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 07:10:26 +0000
Message-ID: <411966.rc2113359110@nixpkgs.nixlore.dev>
In-Reply-To: <411966.patch.6ca1ec94f5d6@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev> <411966.patch.6ca1ec94f5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#discussion_r2113359110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -501,7 +507,11 @@ let
>            !(stdenv'.hostPlatform.isDarwin)
>          &&
>            # Regression tests currently fail in pkgsMusl because of a difference in EXPLAIN output.
> -          !(stdenv'.hostPlatform.isMusl);
> +          !(stdenv'.hostPlatform.isMusl)
> +        &&
> +          # Modifying block sizes is expected to break regression tests.
> +          # https://postgrespro.com/list/thread-id/1226562

Let's use the official upstream archives instead of a fork.

```suggestion
          # https://postgr.es/m/E1TJOeZ-000717-Lg%40wrigleys.postgresql.org
```
