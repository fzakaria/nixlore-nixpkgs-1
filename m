From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Tue, 01 Oct 2024 14:50:49 +0000
Message-ID: <322815.rc1783009942@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1783009942
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,363 @@
> [...]
> +                `/etc/nix-bitcoin-secrets/bitcoin-rpcpassword-public` (for nix-bitcoin default)
> +              '';
> +            };
> +          };
> +        };
> +
> +        consensus.finalityDelay = mkOption {
> +          type = types.number;

Just doublechecking that this in fact can be either a float and int, both positive and negative? Maybe `types.numbers.nonnegative` or `types.ints.unsigned` would be more fitting?
