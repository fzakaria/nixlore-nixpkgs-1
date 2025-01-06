From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 17:57:55 +0000
Message-ID: <371463.rc1904465678@nixpkgs.nixlore.dev>
In-Reply-To: <371463.patch.5d524ce3764e@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.patch.5d524ce3764e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904465678
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cargoHash = "sha256-Gn+SjzGaxnGKJYI9+WyE1+TzlF/2Ne43aKbXrSzfQKM=";
> +
> +  postInstall = ''
> +    # Upstream renames the extension when packaging
> +    # https://github.com/pksunkara/pgx_ulid/blob/084778c3e2af08d16ec5ec3ef4e8f345ba0daa33/.github/workflows/release.yml#L81
> +    # Upgrade scripts should be added later, so we also rename them with wildcard
> +    # https://github.com/pksunkara/pgx_ulid/issues/49
> +    ${util-linux}/bin/rename ${pname} ulid $out/share/postgresql/extension/${pname}*

(nit, non-blocking)

What if I'd like to override the package with some special things - and to make a better distinction to the base package want to overrideAttrs `pname`, too?

Nothing, yet. But once we switch to a finalAttrs pattern, which could happen very quickly, if we end up using `postgresqlTestExtension`, then.. this would suddenly break.

Ok, only theoretical problem at this stage, but it's bad practice to use pname through the derivation like that.

No matter what we set pname to - the files in the source are named `pgx_ulid`, so we should hardcode that knowledge here.
