From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: fix pg_config --libdir
Date: Sat, 15 Feb 2025 21:16:12 +0000
Message-ID: <382380.rc1957192372@nixpkgs.nixlore.dev>
In-Reply-To: <382380.patch.4b1914205359@nixpkgs.nixlore.dev>
References: <382380@nixpkgs.nixlore.dev> <382380.patch.4b1914205359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382380#discussion_r1957192372
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -636,7 +636,6 @@ lib.makeScope pkgs.newScope (
>                {
>                  name = "pdo_pgsql";
>                  internalDeps = [ php.extensions.pdo ];
> -                buildInputs = [ libpq ];
>                  configureFlags = [ "--with-pdo-pgsql=${lib.getDev libpq}" ];

@ma27 we added libpq as a buildInput here as a last fix in https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2599973745, even though we had it via `--with-pdo-pgsql` already.

This explains why - it now builds fine without passing it as extra buildInput again, because pg_config returns the right values.
