From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Fri, 24 Apr 2026 21:09:23 +0000
Message-ID: <506343.rc3140303040@nixpkgs.nixlore.dev>
In-Reply-To: <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3140303040
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260424210923.WdpalXw13a_4iXHmS8h7k3WHTB_IJWUFTJpqp8B8AFI@z>

> diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
> @@ -0,0 +1,141 @@
> [...]
> +        # Consumer wiring: register want, read result.
> +        contracts.databaseConnection.want.webapp = {
> +          inherit (config.services.webapp) db;
> +        };
> +        services.webapp.db.result = config.contracts.databaseConnection.results.webapp.db;
> +
> +        # Provider wiring: read requests, register provider.
> +        services.pgProvider.databaseConnection = config.contracts.databaseConnection.requests;

I don't understand what happens here. 
Is there any situation where, this option (which is of contract type databaseConnection) has another value as the one you set here?
Maybe the parameter should be default to this, and be `readonly = true` (https://noogle.dev/f/lib/mkOption/)
