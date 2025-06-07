From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 11:52:54 +0000
Message-ID: <391544.rc2133775909@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118149839@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118149839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133775909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1387,17 +1418,48 @@ let
> [...]
> +                        inherit headError;
> +                      };
> +                      headError = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
> +                      value = null;
> +                    };
> +              in
> +              checkedAndMerged;
> +          };

@infinisil I want that too, but I'm skeptical until I've seen numbers that prove that v2 is not significantly worse when applied to all primitive types.

> the performance report shows about 0.1% more allocations

I've seen a NixOS evaluation to be on the order of 5 times more sensitive to module system changes than the overall Nixpkgs evaluation (which only has a tiny bit of NixOS eval in it).
Multiply that by a factor of options that have a primitive type as opposed to composite types of about 4 and we end up with about 2% loss of performance. Simplicity might still be worth the cost, but the real number may well be worse.
