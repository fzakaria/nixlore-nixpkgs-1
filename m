From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Wed, 13 Aug 2025 10:49:40 +0000
Message-ID: <391544.rc2272943202@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133792163@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133792163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2272943202
X-GitHub-Login: hsjobeki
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

Would you be okay with delaying this into a follow-up PR? I'm not sure if its required right now. It might be okay to make this assumption based on the current types that implement merge.v2
