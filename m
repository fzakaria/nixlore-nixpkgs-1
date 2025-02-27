From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: enable support for SQLite and PostgreSQL backends
Date: Thu, 27 Feb 2025 06:43:38 +0000
Message-ID: <384804.rc1972968791@nixpkgs.nixlore.dev>
In-Reply-To: <384804.rc1971005031@nixpkgs.nixlore.dev>
References: <384804@nixpkgs.nixlore.dev> <384804.rc1971005031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384804#discussion_r1972968791
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
> @@ -16,24 +26,35 @@ mkKdeDerivation {
> [...]
>  
>    # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
>    postFixup = ''
>      mkdir -p $out/nix-support
> -    echo "${mariadb}" > $out/nix-support/depends
> +     ${lib.optionalString (backend == "mysql") "echo '${mariadb}' >> $out/nix-support/depends"}
> +     ${lib.optionalString (backend == "postgres") "echo '${postgresql}' >> $out/nix-support/depends"}
> +     ${lib.optionalString (backend == "sqlite") "echo '${sqlite}' >> $out/nix-support/depends"}

Postgres does need a reference: https://invent.kde.org/pim/akonadi/-/blob/master/src/server/storage/dbconfigpostgresql.cpp?ref_type=heads#L145
