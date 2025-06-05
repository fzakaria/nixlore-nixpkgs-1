From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 05 Jun 2025 13:59:35 +0000
Message-ID: <391544.rc2128933302@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118149839@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118149839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2128933302
X-GitHub-Login: infinisil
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

@roberth I don't think that's worth it, because we want to have the new merge function on all types and deprecate the old one at some point. We shouldn't think of it as the fast and slow versions, but rather old and new. The new functionality inevitably comes with a bit of a performance penalty, but it's not much, the performance report shows about 0.1% more allocations (albeit the focus is on packages, not modules). Would be good if @hsjobeki could make a more targeted performance check.
