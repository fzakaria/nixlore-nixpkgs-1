From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 20 Jun 2025 06:16:27 +0000
Message-ID: <391544.rc2158133472@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2157645991@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2157645991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2158133472
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1438,12 +1500,47 @@ let
> [...]
> +                        else
> +                          def.value;
> +                    }
> +                  ) defs
> +                );
> +              in
> +              if finalType.merge ? v2 then
> +                finalType.merge.v2 {

> Use `types.addCheck` instead."

I wouldn't encourage use of `addCheck` as long as it is in broken state? -> https://github.com/NixOS/nixpkgs/issues/396021
