From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add section about pg_config
Date: Thu, 03 Jul 2025 17:15:37 +0000
Message-ID: <421516.rc2183309731@nixpkgs.nixlore.dev>
In-Reply-To: <421516.rc2178350501@nixpkgs.nixlore.dev>
References: <421516@nixpkgs.nixlore.dev> <421516.rc2178350501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421516#discussion_r2183309731
X-GitHub-Login: Ma27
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

Ehm, I could've sworn that I removed it.

I'll blame it on the >30 degrees in my flat when I did this ;)
