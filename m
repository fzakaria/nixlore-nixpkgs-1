From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Wed, 11 Jun 2025 20:52:59 +0000
Message-ID: <403645.rc2141070856@nixpkgs.nixlore.dev>
In-Reply-To: <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2141070856
X-GitHub-Login: Ma27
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

I think it would be good to mention `postgresql.target` in here and what it's difference is (postgresql being ready vs. postgresql being ready and writable).
