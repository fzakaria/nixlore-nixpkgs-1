From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Tue, 15 Jul 2025 17:11:22 +0000
Message-ID: <425384.rc2208085154@nixpkgs.nixlore.dev>
In-Reply-To: <425384.patch.078f0f61c328@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev> <425384.patch.078f0f61c328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#discussion_r2208085154
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -671,6 +671,9 @@ let
>                substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$dev/nix-support/pg_config.env" \
>                  --replace-fail "${postgresql}" "$out" \
>                  --replace-fail "${postgresql.man}" "$out"
> +
> +              # populate nix-support/propagated-build-inputs
> +              eval fixupPhase

This is certainly quite hacky. I can't think of anything better, though. Maybe we could create a "proper" derivation, which copies all the symlinks from the buildEnv and then runs all the regular phases. Or we could extend buildEnv to support more things. Outputs, phases, ..

But both of that seems more than we should do to unbreak `python3Packages.pgvector` *now*.
