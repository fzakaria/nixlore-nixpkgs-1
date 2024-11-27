From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 12:18:29 +0000
Message-ID: <332699.rc1860561524@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1858799337@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1858799337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860561524
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/merchant.nix b/nixos/modules/services/finance/taler/merchant.nix
> @@ -0,0 +1,109 @@
> [...]
> +              '';
> +            };
> +            LEGAL_PRESERVATION = lib.mkOption {
> +              type = lib.types.str;
> +              internal = true;
> +              default = "10 years";
> +              description = "How long to keep data in the database for tax audits after the transaction has completed.";
> +            };

In retrospect, this might have been a bit unnecessary as this is part of the taler settings and not something for NixOS devs, so I removed it earlier.

Currently, the only internal option is `settings.services.taler.merchant.merchantdb-postgres.SQL_DIR`, which I think should stay that way since it points to the nix store.
