From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] where-is-my-sddm-theme: 1.9.1 -> 1.9.2
Date: Wed, 12 Jun 2024 13:15:47 +0000
Message-ID: <319311.rc1636446276@nixpkgs.nixlore.dev>
In-Reply-To: <319311.patch.165080a7138a@nixpkgs.nixlore.dev>
References: <319311@nixpkgs.nixlore.dev> <319311.patch.165080a7138a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319311#discussion_r1636446276
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
> @@ -33,13 +33,13 @@ lib.checkListOfEnum "where-is-my-sddm-theme: variant" validVariants variants
> [...]
> +  version = "1.9.2";
>  
>    src = fetchFromGitHub {
>      owner = "stepanzubkov";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-o9SpzSmHygHix3BUaMQRwLvgy2BdDsBXmiLDU+9u/6Q=";
> +    repo = "where-is-my-sddm-theme";

What is the point of hardcoding `repo`? If you want to avoid `rec`, then you forgot remove it. In any case, simple derivations like this are not a place where "antipatterns" can lead to serious problems. Also, there is no code style convention in nixpkgs, so there is no reason to change the code style.

All you need for update is change version and hashes like @r-ryantm does
