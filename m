From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 20:07:01 +0000
Message-ID: <371463.rc1904588000@nixpkgs.nixlore.dev>
In-Reply-To: <371463.rc1904456782@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.rc1904456782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904588000
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/pgx_ulid.nix b/nixos/tests/postgresql/pgx_ulid.nix
> @@ -0,0 +1,93 @@
> [...]
> +            inherit package;
> +            enable = true;
> +            enableJIT = lib.hasInfix "-jit-" package.name;
> +            extensions =
> +              ps: with ps; [
> +                pgx_ulid
> +              ];
> +            settings.shared_preload_libraries = "pgx_ulid";

@pksunkara is this an inconsistency in the [README here](https://github.com/pksunkara/pgx_ulid/blob/084778c3e2af08d16ec5ec3ef4e8f345ba0daa33/README.md?plain=1#L250) or am I missing something? I can't seem to be able to find renaming of `.so` files in the [release workflow](https://github.com/pksunkara/pgx_ulid/blob/master/.github/workflows/release.yml).
