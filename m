From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Tue, 12 Nov 2024 07:41:41 +0000
Message-ID: <355010.rc1837613403@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836054386@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836054386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837613403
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

> So this **will** break.

So I checked out your branch and don't get an eval error here - and I don't understand why. So let me rephrase that "it *should* break". Something must be going wrong somewhere...

... right: The current test setup *intends* to run all tests with and without jit, by passing all the package variants. But the postgresql module treats the jit config option as the source of truth, and thus always disables jit again.

So `nixosTests.postgresql.postgresql.postgresql_16_jit.postgresql` will actually run without JIT. Tests are broken.
