From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 19:00:24 +0000
Message-ID: <355010.rc1837083722@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836054386@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836054386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837083722
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -42,6 +51,7 @@ let
>            services.postgresql = {
>              inherit (package) ;
>              enable = true;
> +            extraPlugins = ps: with ps; [ plv8 ];

The idea is not to test any specific extension, but rather any one that requires the hardening to be relaxed. We already have 120 instances of PostgreSQL VM tests, I'd be reluctant to create five more.
