From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.postgrest: 12.0.3 -> 12.2.7; fix static build
Date: Sun, 09 Feb 2025 14:19:15 +0000
Message-ID: <380422.rc1948117549@nixpkgs.nixlore.dev>
In-Reply-To: <380422.patch.8b285d305d8e@nixpkgs.nixlore.dev>
References: <380422@nixpkgs.nixlore.dev> <380422.patch.8b285d305d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380422#discussion_r1948117549
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2784,6 +2784,20 @@ self: super: {
>    # https://github.com/brandonchinn178/tasty-autocollect/issues/54
>    tasty-autocollect = dontCheck super.tasty-autocollect;
>  
> +  # Megaparsec 9.7. merged, but unreleased
> +  configurator-pg = doJailbreak super.configurator-pg;
> +
> +  # Remove one upper bounds for tasty-quickcheck are bumped.

There is a section in configuration-common where a lot of these tasty-quickcheck overrides are grouped together. Though, maybe not worth it moving these around since this can be dropped on the next hackage bump IIUIC?
