From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add section about pg_config
Date: Tue, 01 Jul 2025 19:05:57 +0000
Message-ID: <421516.rc2178350501@nixpkgs.nixlore.dev>
In-Reply-To: <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
References: <421516@nixpkgs.nixlore.dev> <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421516#discussion_r2178350501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -260,6 +260,36 @@ Thus:
> [...]
> +* The upstream implementation expects `pg_config` to be placed into the same directory as the `postgres` binary (i.e. `$out/bin`) however the better place in nixpkgs was `$dev/bin` for a smaller runtime closure and no cyclic references.
> +
> +  For that, two wrapper scripts in both `$out/bin` and `$dev/bin` were used with the former approach, but this required numerous workarounds for several behavioral edge-cases.
> +  E.g. `$dev/bin/pg_config` required its argv0 being set to `$out/bin/pg_config`, but a file needed to exist in `$out/bin/pg_config`.
> +  However, some extensions (e.g. timescaledb) expected a `pg_config` to exist in the same dir as `$out/bin/pg_config`, so this script had to hand over to `$dev/bin/pg_config` if the latter also existed on PATH.
> +
> +  This approach was pretty complex and error-prone, e.g. it depended on the correct order of store paths in `$PATH`.
> +

```suggestion
```

This is a left-over replaced with the item above, right? Or do I mis-understand?
