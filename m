From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] contracts: init
Date: Fri, 24 Apr 2026 20:37:30 +0000
Message-ID: <506343.rc3140172258@nixpkgs.nixlore.dev>
In-Reply-To: <506343.patch.d569d606f96a@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.patch.d569d606f96a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3140172258
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260424203730.gQeJ8ZLz04eDhPzXw5baCqxE-drBU5tiVX7M8GJJcVo@z>

> diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
> @@ -0,0 +1,141 @@
> [...]
> +        };
> +      };
> +
> +      config = {
> +        contractTypes.databaseConnection = dbContractDef;
> +
> +        # Consumer wiring: register want, read result.
> +        contracts.databaseConnection.want.webapp = {

I find this more readable, espacially when seeing the wiring in the other direction, right after.

```
contracts.databaseConnection.want.webapp.db = config.services.webapp.db;
```
