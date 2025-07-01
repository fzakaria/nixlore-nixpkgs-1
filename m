From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add section about pg_config
Date: Tue, 01 Jul 2025 14:49:27 +0000
Message-ID: <421516.rc2177817660@nixpkgs.nixlore.dev>
In-Reply-To: <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
References: <421516@nixpkgs.nixlore.dev> <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421516#discussion_r2177817660
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -260,6 +260,36 @@ Thus:
> [...]
> +  `$dev/bin` for a smaller runtime closure and no cyclic references.
> +
> +  For that, two wrapper scripts in both `$out/bin` and `$dev/bin` were used with the former
> +  approach, but this required numerous workarounds for several behavioral edge-cases. E.g.
> +  `$dev/bin/pg_config` required its argv0 being set to `$out/bin/pg_config`, but a file
> +  needed to exist in `$out/bin/pg_config`. However, some extensions (e.g. timescaledb)
> +  expected a `pg_config` to exist in the same dir as `$out/bin/pg_config`, so this script
> +  had to hand over to `$dev/bin/pg_config` if the latter also existed on PATH.

With the "what if we did X" approach from the previous comment in mind, we should describe "what if we put pg_config into the dev output" here.

But, I think this historical record is too detailed and complicated. We could instead link to relevant commits introducing this complexity? This would also avoid looking them up manually, but would allow to keep the actual docs a bit simpler.

In any case, the main reason for not doing pg_config in `$dev` is surely complexity and that the solution is still brittle in the end.
