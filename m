From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Mon, 09 Jun 2025 13:39:40 +0000
Message-ID: <407920.rc2135744680@nixpkgs.nixlore.dev>
In-Reply-To: <407920.patch.ef5af85ce0cb@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.patch.ef5af85ce0cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2135744680
X-GitHub-Login: Ma27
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

Would it make sense to re-use the list from `paths` (i.e. only the `postgresql` outputs) and do something like

```
${concatMapStringsSep "\n" (output: ''--replace-fail "${output}" "$out"'') postgresqlOutputs
```
