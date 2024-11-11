From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 22:38:19 +0000
Message-ID: <355010.rc1837276763@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836055296@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836055296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837276763
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -344,25 +344,33 @@ let
> [...]
> -      postgresql = postgresql.withJIT;
> -    } f;
> -    passthru.withoutJIT = postgresqlWithPackages {
> -      inherit buildEnv;
> -      postgresql = postgresql.withoutJIT;
> -    } f;
> +    passthru = {
> +      inherit extraPackages;

Pushed a migration to use the `extensions` lingo that matches upstream.

Not touching `withPackages` or `pkgs` at this time, only the module and the package passthru.
