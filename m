From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Wed, 04 Sep 2024 12:20:08 +0000
Message-ID: <338267.rc1743676902@nixpkgs.nixlore.dev>
In-Reply-To: <338267.rc1737464879@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.rc1737464879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1743676902
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -312,17 +379,84 @@ let
>      badPlatforms = platforms;
>    };
>  
> -  checkMetaAttr = k: v:
> -    if metaTypes?${k} then
> -      if typeCheck metaTypes.${k} v then
> +  # Type of a meta.problems.* value
> +  problemTypes = with lib.types; {

It seems `elem` is not defined, should I import it or define it ?
