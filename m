From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 31 May 2025 18:26:46 +0000
Message-ID: <391544.rc2118149839@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2118149839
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

I don't have the data to back this up, but this looks expensive.
It seems to be worth considering to return a v1 type if both sides are v1.
The idea being that if the check is cheap *and* we don't have to report the error, we don't have to allocate an attrset for it.

Also this decision could be determined statically, and while that doesn't have much benefit in the context of submodules, it will improve performance for `types.record`, which doesn't let its options structure depend on definitions in arbitrary ways.
