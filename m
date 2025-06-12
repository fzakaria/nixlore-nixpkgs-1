From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Thu, 12 Jun 2025 17:42:12 +0000
Message-ID: <403645.rc2143308254@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2141070856@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2141070856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2143308254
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

I looked into the docs part.. and I wonder whether we can just remove the whole `#### as a service user` section now?

It's only advantage is, that it "re-uses systemd's dependency ordering". But aren't we using this very explicitly now with `postgresql.target` as well? This means there would only be the disadvantage of having to grant the service user much higher privileges.. which I think is something we should actually not advise for.
