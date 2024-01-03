From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghcjs: fix unevaluatable packages
Date: Wed, 03 Jan 2024 16:40:31 +0000
Message-ID: <278224.rc1440663053@nixpkgs.nixlore.dev>
In-Reply-To: <278224.rc1440632726@nixpkgs.nixlore.dev>
References: <278224@nixpkgs.nixlore.dev> <278224.rc1440632726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278224#discussion_r1440663053
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1167,7 +1167,9 @@ rec {
>    recurseIntoAttrs =
>      # An attribute set to scan for derivations.
>      attrs:
> -    attrs // { recurseForDerivations = true; };
> +    if (attrs != null)
> +    then attrs // { recurseForDerivations = true; }
> +    else null;

Dropped `lib/` changes and switched to `llvmPackages = {};`. That fixes eval for me as well.
