From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: enable support for SQLite and PostgreSQL backends
Date: Wed, 26 Feb 2025 22:19:42 +0000
Message-ID: <384804.rc1972502229@nixpkgs.nixlore.dev>
In-Reply-To: <384804.rc1971005031@nixpkgs.nixlore.dev>
References: <384804@nixpkgs.nixlore.dev> <384804.rc1971005031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384804#discussion_r1972502229
X-GitHub-Login: Shawn8901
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

changed, so that we write the nix-support/depends just for the mysql backend.
