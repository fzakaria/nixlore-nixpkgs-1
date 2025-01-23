From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Thu, 23 Jan 2025 22:33:07 +0000
Message-ID: <375435.rc1927773998@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc1923669744@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc1923669744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r1927773998
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -211,6 +211,20 @@ let
>        };
>      };
>  
> +    pkgsBolt = nixpkgsFun {

> > The problem is that these things also make it way too easy to use them within Nixpkgs, and then we end up with a layering violation where a single package is going through a whole distinct package set out of convenience.
> 
> We can add in a config option similar to the aliases one which enables the subsets. Then have it disabled in Hydra / CI.

Oh that's not a bad idea!
