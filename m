From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 13:02:18 +0000
Message-ID: <332699.rc1860623698@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1858799337@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1858799337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860623698
X-GitHub-Login: D4ndellion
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

I believe it would be more common to solve that kind of thing via the flow I described in https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1858793123 then.

AFAIK other users of this pattern are usually things that don't used RFC-42-style settings and a generator, and thus require an option definition. In taler's case though you have an undocumented but defined option already, from the freeformType. So you can just set it.

This isn't super important so I wont block on it or anything (like I said in the main post)
