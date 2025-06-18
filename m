From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: set services.postgresql.package in remote-databases test
Date: Wed, 18 Jun 2025 14:04:22 +0000
Message-ID: <417821.rc2154701759@nixpkgs.nixlore.dev>
In-Reply-To: <417821@nixpkgs.nixlore.dev>
References: <417821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417821#discussion_r2154701759
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/remote-databases.nix b/nixos/tests/web-apps/mastodon/remote-databases.nix
> @@ -146,6 +151,9 @@ import ../../make-test-python.nix (
>              ];
>            };
>  
> +          # We need this for the mastodon-init-db.service
> +          services.postgresql.package = nodes.databases.services.postgresql.package;
> +

This seems like the `mastodon-init-db.service` is at fault. It should not depend on the postgresql server package. It should just point to `pkgs.postgresql` to call `psql` (I didn't look into it, but that's what I assume it needs postgresql for).
