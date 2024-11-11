From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 07:14:06 +0000
Message-ID: <355010.rc1836054386@nixpkgs.nixlore.dev>
In-Reply-To: <355010.patch.68d964338895@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.patch.68d964338895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1836054386
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -42,6 +51,7 @@ let
>            services.postgresql = {
>              inherit (package) ;
>              enable = true;
> +            extraPlugins = ps: with ps; [ plv8 ];

So far we didn't have any extensions used in the main `postgresql` test. I *think* this might have been on purpose, since we have other tests including extensions. I'm not sure what the reasoning behind it was, though.
