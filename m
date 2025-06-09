From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Mon, 09 Jun 2025 18:57:13 +0000
Message-ID: <407920.rc2136287135@nixpkgs.nixlore.dev>
In-Reply-To: <407920.rc2135744680@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.rc2135744680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2136287135
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -598,66 +598,77 @@ let
> [...]
> +          in
> +          ''
> +            wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
> +
> +            mkdir -p "$out/nix-support"
> +            substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$out/nix-support/pg_config.env" \
> +              --replace-fail "${postgresql}" "$out" \
> +              --replace-fail "${postgresql.man}" "$out"

I was 90% through implementing that change.. and then thought about a case where we add some other output to `paths`, which is **not** part of the `pg_config` output. In this case the `--replace-fail` would fail.. and we'd have to reverse the logic again.

Instead, I added a comment to `paths` to consider keeping in-sync with the `postBuild` command.
