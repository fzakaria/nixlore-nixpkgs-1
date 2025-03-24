From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 24 Mar 2025 16:09:22 +0000
Message-ID: <392710.rc2010492460@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2010452374@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2010452374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010492460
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

It is a dependency indeed. I didn't look that much into how to propagate it, but I agree that it should be done automatically (though not sure how).

Source (upstream readme): https://github.com/tensorchord/VectorChord?tab=readme-ov-file#requirements

Note that pgvector != pgvecto-rs
