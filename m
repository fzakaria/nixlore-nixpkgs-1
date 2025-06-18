From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: set services.postgresql.package in remote-databases test
Date: Wed, 18 Jun 2025 15:11:00 +0000
Message-ID: <417821.rc2154874605@nixpkgs.nixlore.dev>
In-Reply-To: <417821.rc2154701759@nixpkgs.nixlore.dev>
References: <417821@nixpkgs.nixlore.dev> <417821.rc2154701759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417821#discussion_r2154874605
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

Correct, that's ultimately only a problem because we don't have a nice small "postgresql client" package (which I don't propose to introduce here :D).

Of course, the `mastodon-init-db.service` could also check whether the PostgreSQL service is enabled and then re-use that package - and only if it's disabled fallback to `pkgs.postgresql`. In any case, solving this for the test only, will break it for users in the same situation.
