From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 20 Jun 2025 12:39:41 +0000
Message-ID: <391544.rc2158869239@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2157645991@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2157645991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2158869239
X-GitHub-Login: roberth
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

Oof. Didn't think of that. So we currently have no completely correct way of restricting a type.
Doing it with a proper type constructor would be safe, and the returned type could support type merging.
(i.e. it'd behave like `attrsOf` except it's not a container and it checks)
