From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: assert postgresql is below v17
Date: Sun, 22 Jun 2025 15:42:52 +0000
Message-ID: <418962.c2994283531@nixpkgs.nixlore.dev>
In-Reply-To: <418962@nixpkgs.nixlore.dev>
References: <418962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418962#issuecomment-2994283531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The source for that is that the test broke? Or do we have an upstream issue?

It's `postgresqlPackages.pgvecto-rs` that does not support PG 17, yet:

https://github.com/NixOS/nixpkgs/blob/1867c65f04391836b1b5e00ac2d82b164b445fd7/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix#L120-L125

IIRC, there is a newer version for pgvecto-rs, but that's not supported by Immich, yet. I think there was an upstream issue for this, too, but the way forward will be: https://github.com/NixOS/nixpkgs/pull/392710
