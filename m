From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Sat, 16 Nov 2024 16:31:23 +0000
Message-ID: <355010.rc1845054426@nixpkgs.nixlore.dev>
In-Reply-To: <355010.patch.68d964338895@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.patch.68d964338895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1845054426
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -26,23 +26,41 @@ let
> [...]
> +            inherit package enableJIT;
>              enable = true;
> -            enableJIT = lib.hasInfix "-jit-" package.name;
> +            # plv8 doesn't support postgresql with JIT, so we only run the test
> +            # for the non-jit variant.
> +            # TODO(@Ma27) split this off into its own VM test and move a few other
> +            # extension tests to use postgresqlTestExtension.
> +            extensions = lib.mkIf (!enableJIT) (ps: with ps; [ plv8 ]);

We could also depend on whether `plv8` is marked as broken here instead of explicitly on the JIT condition. WDYT?

(optional)
