From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Fri, 09 May 2025 08:55:23 +0000
Message-ID: <403645.rc2081242796@nixpkgs.nixlore.dev>
In-Reply-To: <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2081242796
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -862,11 +830,66 @@ in
> [...]
> +
> +      path = [ cfg.finalPackage ];
> +      environment.PGPORT = builtins.toString cfg.settings.port;
> +
> +      # Wait for PostgreSQL to be ready to accept connections.
> +      script =
> +        ''
> +          while ! psql -d postgres -c "" 2> /dev/null; do

Ah, question: does this actually check for writes being possible?
Because this seems to be the same loop as in the old ExecStartPost and the logs in the original bugreport failed at `ALTER ROLE`.
