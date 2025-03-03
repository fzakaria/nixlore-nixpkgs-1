From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: enable support for SQLite and PostgreSQL backends
Date: Mon, 03 Mar 2025 16:42:42 +0000
Message-ID: <384804.rc1977838664@nixpkgs.nixlore.dev>
In-Reply-To: <384804.rc1974802416@nixpkgs.nixlore.dev>
References: <384804@nixpkgs.nixlore.dev> <384804.rc1974802416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384804#discussion_r1977838664
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
> @@ -16,24 +26,40 @@ mkKdeDerivation {
> [...]
>    # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
> -  postFixup = ''
> -    mkdir -p $out/nix-support
> -    echo "${mariadb}" > $out/nix-support/depends
> -  '';
> +
> +  postFixup =
> +    lib.optional (backend == "mysql" || backend == "postgres") ''

it should now just create an empty folder for sqlite backend, for the rest if will behave like before.
