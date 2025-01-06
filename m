From: "pksunkara" <pksunkara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 22:36:20 +0000
Message-ID: <371463.rc1904706355@nixpkgs.nixlore.dev>
In-Reply-To: <371463.rc1904456782@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.rc1904456782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904706355
X-GitHub-Login: pksunkara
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

I think inconsistency. Renaming `.so` would cause issues.
