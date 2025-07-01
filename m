From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add section about pg_config
Date: Tue, 01 Jul 2025 14:41:51 +0000
Message-ID: <421516.rc2177795125@nixpkgs.nixlore.dev>
In-Reply-To: <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
References: <421516@nixpkgs.nixlore.dev> <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421516#discussion_r2177795125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -260,6 +260,36 @@ Thus:
> 
>  This leaves a small gap of a couple of weeks after the latest minor release and the end of our support window for the .05 release, in which there could be an emergency release to other major versions of PostgreSQL - but not the oldest major we have in that branch. In that case: If we can't trivially patch the issue, we will mark the package/version as insecure **immediately**.
> 
> +## `pg_config` {#module-services-postgres-pg_config}
> +
> +`pg_config` is not part of the `postgresql`-package itself. It is available under `postgresql_<major>.pg_config`
> +and `libpq.pg_config`. Use the `pg_config` from the postgresql package you're using in your build.

Although the remainder of the file is not written that way, yet, I think, ever since I learned that we have the "one sentence per line" rule in the contribution guideline for the docs, it becomes visible for me. So:
```suggestion
`pg_config` is not part of the `postgresql`-package itself.
It is available under `postgresql_<major>.pg_config` and `libpq.pg_config`.
Use the `pg_config` from the postgresql package you're using in your build.
```
(same for the remainder of this PR)
