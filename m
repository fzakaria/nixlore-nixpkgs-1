From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 09:24:54 +0000
Message-ID: <411958.rc2182305981@nixpkgs.nixlore.dev>
In-Reply-To: <411958.patch.82248a6f7ae1@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.patch.82248a6f7ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2182305981
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -631,7 +631,7 @@ in
>              null;
>        in
>        lib.optional (unstableState != null) ''
> -        PostgreSQL ${cfg.package.psqlSchema} is currently ${unstableState},
> +        PostgreSQL ${lib.versions.major cfg.package.version} is currently ${unstableState},

@Zaczero while you're on it, could you please squash the last two commits into the commits where those things are introduced? No need to keep intra-PR-history intact, we should have atomic commits here instead of doing it one way first and then changing it to something else in the same PR.
