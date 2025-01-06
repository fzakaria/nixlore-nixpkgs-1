From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 21:42:19 +0000
Message-ID: <371463.rc1904666966@nixpkgs.nixlore.dev>
In-Reply-To: <371463.rc1904465678@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.rc1904465678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904666966
X-GitHub-Login: myypo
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

Makes sense, fixed it
