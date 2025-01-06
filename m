From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 17:48:57 +0000
Message-ID: <371463.rc1904456782@nixpkgs.nixlore.dev>
In-Reply-To: <371463.patch.e66f498baf4e@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.patch.e66f498baf4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904456782
X-GitHub-Login: wolfgangwalther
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

(blocking, this needs to be figured out)

Upstream tells us to load `ulid` as preload_library:

https://github.com/pksunkara/pgx_ulid/tree/master?tab=readme-ov-file#monotonicity

Should we rename the `.so` file for consistency, too?
