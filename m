From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Thu, 23 Jan 2025 22:29:29 +0000
Message-ID: <375435.rc1927770569@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc1923669744@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc1923669744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r1927770569
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -211,6 +211,20 @@ let
>        };
>      };
>  
> +    pkgsBolt = nixpkgsFun {

> The problem is that these things also make it way too easy to use them within Nixpkgs, and then we end up with a layering violation where a single package is going through a whole distinct package set out of convenience.

We can add in a config option similar to the aliases one which enables the subsets. Then have it disabled in Hydra / CI.

> But that's a general problem that needs to be solved, by making these inaccessible from within Nixpkgs while still being a convenience layer on top, so if this is really useful it can stay. I think there's no justification for building this set on Hydra, though.

I kinda agree but its also good to ensure things work.
