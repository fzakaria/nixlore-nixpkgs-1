From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 00:08:28 +0000
Message-ID: <391544.rc2133088588@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133088588
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -801,42 +818,43 @@ let
> [...]
> +                value = mapAttrs (
> +                  n: v:
> +                  if lazy then
> +                    v.optionalValue.value or elemType.emptyValue.value or v.mergedValue
> +                  else
> +                    v.optionalValue.value
> +                ) evals;
> +                valueMeta.attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) evals;

For my understanding: `valueMeta` allows exposing _anything_ a particular type thinks is useful data from merging definitions, but shouldn't be part of the option's value?

A type can put anything it likes here, similar to `passthru` on packages?

(Nice!)
