From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 21:50:32 +0000
Message-ID: <371463.rc1904673352@nixpkgs.nixlore.dev>
In-Reply-To: <371463.rc1904460962@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.rc1904460962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904673352
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
> @@ -0,0 +1,50 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = nixosTests.postgresql.pgx_ulid.passthru.override postgresql;
> +  };
> +
> +  meta = {
> +    # Support for PostgreSQL 13 was removed in 0.2.0: https://github.com/pksunkara/pgx_ulid/blob/084778c3e2af08d16ec5ec3ef4e8f345ba0daa33/CHANGELOG.md?plain=1#L6
> +    broken = (lib.versionOlder postgresql.version "14") && (lib.versionAtLeast version "0.2.0");

> I'd argue that broken is only relevant for in-tree nixpkgs usage - and there we have 0.2.0 already.

I see, it is redundant because we only package `0.2.0` of the extension. Fixed.
