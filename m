From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Thu, 12 Jun 2025 18:19:15 +0000
Message-ID: <403645.rc2143368758@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2141070856@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2141070856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2143368758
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

I removed this section in a fixup commit, which is easy to drop in case you disagree.

Before the drop, I didn't really know where to put the information about `postgresql.target` without repeating myself.

Edit: Will fix the docs builds later, once we know where we go from here. Didn't look, but they surely are because of the redirects that need to be adjusted.
