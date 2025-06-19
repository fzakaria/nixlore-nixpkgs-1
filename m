From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: set services.postgresql.package in remote-databases test
Date: Thu, 19 Jun 2025 07:00:02 +0000
Message-ID: <417821.rc2156284863@nixpkgs.nixlore.dev>
In-Reply-To: <417821.rc2154701759@nixpkgs.nixlore.dev>
References: <417821@nixpkgs.nixlore.dev> <417821.rc2154701759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417821#discussion_r2156284863
X-GitHub-Login: erictapen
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

Yeah let's make the module understand wether it's running on a system with postgresql enabled. This way the test gets fixed and users don't run into this error.
