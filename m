From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 24 Mar 2025 23:16:17 +0000
Message-ID: <392710.rc2011048038@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2010452374@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2010452374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2011048038
X-GitHub-Login: diogotcorreia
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

I took a look at the postgres derivation and there does not seem to exist a way to achieve this at the moment. We would likely need to change the [`postgresqlWithPackages` function](https://github.com/NixOS/nixpkgs/blob/47e680955e6e54d59f723d291f7342fe8df05997/pkgs/servers/sql/postgresql/generic.nix#L490) to read some `propagatedExtensions` attribute from the derivations.

However, consider the following:
- it would make it harder to override the versions of the dependencies (e.g., have pgvector from nixpkgs stable, but vectorchord from unstable), and could be confusing what propagates what;
- the user already has to execute `CREATE EXTENSION vector;`, so they are aware of the dependency;
- in this particular case, the main use case of this extension is Immich, which already has a NixOS module and will therefore handle this transparently anyway (as per the last point).

I'm not *opposed* to automatically propagate the dependency, but I don't see the need to. With that said, if you feel like it'd be better to propagate it, let me know and we'll figure something out infrastructure-wise.
