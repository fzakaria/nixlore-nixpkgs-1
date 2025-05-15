From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Thu, 15 May 2025 01:51:45 +0000
Message-ID: <402861.rc2090051100@nixpkgs.nixlore.dev>
In-Reply-To: <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev> <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#discussion_r2090051100
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -49,7 +49,8 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };
>  
> -  KANIDM_BUILD_PROFILE = "release_nixos_${arch}";
> +  KANIDM_BUILD_PROFILE =
> +    if stdenv.hostPlatform.isDarwin then "release_freebsd" else "release_nixos_${arch}";

We customize the release for linux. Looking at the upstream freebsd profile, it seems like it would be worthy of customizing as well. https://github.com/kanidm/kanidm/blob/v1.6.3/libs/profiles/release_freebsd.toml

Could we conditional the profile below instead based on platform, and maybe rename it to nixpkgs?
