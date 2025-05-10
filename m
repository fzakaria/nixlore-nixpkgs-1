From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Sat, 10 May 2025 21:36:05 +0000
Message-ID: <404315.rc2083294204@nixpkgs.nixlore.dev>
In-Reply-To: <404315.patch.3d29b7d3a208@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev> <404315.patch.3d29b7d3a208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#discussion_r2083294204
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -170,6 +170,41 @@ are already created.
> [...]
> +Local connections are made through unix sockets by default and support [peer authentication](https://www.postgresql.org/docs/current/auth-peer.html).
> +This allows system users to login with database roles of the same name.
> +For example, the `postgres` system user is allowed to login with the database role `postgres`.
> +
> +System users and database roles might not always match.
> +In this case, to allow access for a service, you have two options:
> +
> +  1. Create a database role matching your system user during [initialization](#module-services-postgres-initializing).

I think it's a little odd to suggest creating a role matching yoru system user if the precondition is that those don't match ;)
