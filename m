From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 14 Aug 2025 12:59:20 +0000
Message-ID: <391544.rc2276564251@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118149839@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118149839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2276564251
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

These stats are from just duplicating code for the either type. Then i ran a nixos eval with stats=1 and exported this comparison table. I think duplicating the merge codepaths for all our types would create maintainer overhead and could get out of sync with the v2 merge behavior if they are seperate code paths.
