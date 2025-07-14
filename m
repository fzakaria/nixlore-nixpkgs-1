From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Mon, 14 Jul 2025 10:50:22 +0000
Message-ID: <422308.rc2204555929@nixpkgs.nixlore.dev>
In-Reply-To: <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2204555929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -444,10 +446,26 @@ lib.makeScope pkgs.newScope (
> [...]
> +                  ++ lib.optionals (lib.versionAtLeast php.version "8.5") [
> +                    lexbor
> +                  ];
>                  configureFlags = [
>                    "--enable-dom"
>                  ];
> +                env.NIX_CFLAGS_COMPILE = toString [
> +                  "-I../.."

Also suspicious.
