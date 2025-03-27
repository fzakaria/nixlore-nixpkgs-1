From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Thu, 27 Mar 2025 11:32:54 +0000
Message-ID: <392710.rc2016322342@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2010452374@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2010452374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2016322342
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/vectorchord.nix b/nixos/tests/postgresql/vectorchord.nix
> @@ -0,0 +1,79 @@
> [...]
> +          services.postgresql = {
> +            inherit package;
> +            enable = true;
> +            enableJIT = lib.hasInfix "-jit-" package.name;
> +            extensions =
> +              ps: with ps; [
> +                pgvector
> +                vectorchord

> * the user already has to execute `CREATE EXTENSION vector;`, so they are aware of the dependency;

Note that you can do `CREATE EXTENSION vchord CASCADE;` **if** the extension's control file has declared the dependency properly.

> it would make it harder to override the versions of the dependencies (e.g., have pgvector from nixpkgs stable, but vectorchord from unstable), and could be confusing what propagates what;

I think this could be dealt with if the "propagation" was a bit smart about it, for example it would only add the extension if it wasn't added manually already or so?
