From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Tue, 12 Nov 2024 07:22:47 +0000
Message-ID: <355010.rc1837593098@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836054386@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836054386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837593098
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

No, `postgresql-jit` is a test for JIT.

But every postgresql-related test is ran for all versions, for both variants (with and without jit).

See:

https://github.com/NixOS/nixpkgs/blob/b44b70f8d07ca27e3b6e06ca2aee20adba3ab7a0/nixos/tests/postgresql/postgresql.nix#L239-L244

and

https://github.com/NixOS/nixpkgs/blob/b44b70f8d07ca27e3b6e06ca2aee20adba3ab7a0/pkgs/top-level/all-packages.nix#L12205-L12220

So this **will** break.
