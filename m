From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Mon, 02 Jun 2025 16:41:11 +0000
Message-ID: <391544.rc2121668640@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118149839@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118149839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2121668640
X-GitHub-Login: hsjobeki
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

> It seems to be worth considering to return a v1 type if both sides are v1.

Agreed. But here is also a problem: There is no code for a v1 handling, i hooked the v1 logic up to reuse the v2 logic to avoid code duplication. (maybe we can solve this by moving the merge logic up into ` merge = let  ... in { __functor ...}` )
