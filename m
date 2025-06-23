From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Mon, 23 Jun 2025 12:14:38 +0000
Message-ID: <403645.rc2161479337@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2141070856@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2141070856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2161479337
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -91,18 +91,13 @@ database migrations.
> [...]
> 
> -##### in database `postStart` {#module-services-postgres-initializing-extra-permissions-superuser-post-start}
> -
> -**Disadvantage:** need to take care of ordering yourself. In this
> -example, `mkAfter` ensures that permissions are assigned after any
> -databases from `ensureDatabases` and `extraUser1` from `ensureUsers`
> -are already created.
> +##### in database's setup `postStart` {#module-services-postgres-initializing-extra-permissions-superuser-post-start}

Squashed the fixups and fixed the redirects.
