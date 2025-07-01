From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add section about pg_config
Date: Tue, 01 Jul 2025 14:45:20 +0000
Message-ID: <421516.rc2177803726@nixpkgs.nixlore.dev>
In-Reply-To: <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
References: <421516@nixpkgs.nixlore.dev> <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421516#discussion_r2177803726
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -260,6 +260,36 @@ Thus:
> [...]
> +  expected a `pg_config` to exist in the same dir as `$out/bin/pg_config`, so this script
> +  had to hand over to `$dev/bin/pg_config` if the latter also existed on PATH.
> +
> +  This approach was pretty complex and error-prone, e.g. it depended on the correct order
> +  of store paths in `$PATH`.
> +
> +* `pg_config` is only needed to build extensions or libraries linking to `libpq.so`.
> +  With the current approach it's now explicit that this is needed.

I think we should phrase this roughly along the lines of "pg_config should only be needed to build extensions. When linking against libpq, build systems should prefer pkgconfig. For the rare exception, libpq.pg_config can be used".

Aka, historically, too many build systems have depended on pg_config for non-extension stuff, even when they shouldn't have. A well-behaved build system will only use pkgconfig if it links to libpq.
