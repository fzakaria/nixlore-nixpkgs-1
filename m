From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 14 Aug 2025 12:50:55 +0000
Message-ID: <391544.rc2276542856@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133792163@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133792163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2276542856
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,32 @@ let
> [...]
> +              defs = defsFinal;
> +            }
> +          else
> +            {
> +              headError = null;
> +              value = mergedValue;
> +              valueMeta = { };
> +            }

@roberth I think `valueMeta` shouldn't be set by the module system internally, but rather be entirely left up to the types to define, with the module system just exposing it.

To expose the effective type of an option, the module system always has the option to set other attributes in the `options` structure, like `options.foo.effectiveType`.

(discussed with @hsjobeki in a call as well)
