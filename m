From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Sun, 26 Apr 2026 13:18:34 +0000
Message-ID: <506343.rc3143533480@nixpkgs.nixlore.dev>
In-Reply-To: <506343.rc3140303040@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.rc3140303040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3143533480
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260426131834.Nid6kpdyCqmg5jyjrT544gY030GEjvh2xkcWE0ptrQQ@z>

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

they're boilerplate.
i managed to move the first line to `default` now, as you suggested.
`readOnly = true` i unfortunately didn't get to work yet, somehow triggering 'option set twice' type of errors.
